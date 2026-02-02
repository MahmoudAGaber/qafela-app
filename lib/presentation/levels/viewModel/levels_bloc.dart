import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/repository/repository.dart';
import '../../../domain/models/model.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import 'levels_event.dart';
import 'levels_state.dart';

class LevelsBloc extends Bloc<LevelsEvent, LevelsState> {
  final Repository _repository;

  LevelsBloc(this._repository) : super(const LevelsState.initial()) {
    on<LoadLevels>(_onLoadLevels);
    on<LoadUserLevel>(_onLoadUserLevel);
  }

  Future<void> _onLoadLevels(LoadLevels event, Emitter<LevelsState> emit) async {
    emit(const LevelsState.loading());

    try {
      // Get levels from backend
      final levelsResult = await _repository.getLevels();
      
      // Get user data and wallet for current level/points
      final results = await Future.wait([
        _repository.getUser(),
        _repository.getGameStats(),
        _repository.getWallet(),
      ]);

      final userResult = results[0] as Either<Failture, UserM>;
      final gameStatsResult = results[1] as Either<Failture, GameStatsM>;
      final walletResult = results[2] as Either<Failture, WalletM>;

      final user = userResult.fold((_) => null, (u) => u);
      final gameStats = gameStatsResult.fold((_) => null, (stats) => stats);
      final wallet = walletResult.fold((_) => null, (w) => w);

      levelsResult.fold(
        (failure) => emit(LevelsState.error(failure.message)),
        (levels) {
          // Calculate current level and XP from user data
          final currentLevel = user?.level ?? 1;
          final userXP = user?.xp ?? 0; // XP within current level
          
          // Find current level data to get XP required
          final currentLevelData = levels.firstWhere(
            (l) => l.level == currentLevel,
            orElse: () => levels.first,
          );
          
          // Calculate total XP (current level XP required + user's current XP)
          final currentLevelXPRequired = currentLevelData.xpRequired;
          final totalXP = currentLevelXPRequired + userXP;
          
          // Mark levels as current, completed, or locked
          final levelsWithState = levels.map((level) {
            final isCurrent = level.level == currentLevel;
            final isCompleted = level.level < currentLevel;
            final isLocked = level.level > currentLevel;
            
            return level.copyWith(
              isCurrent: isCurrent,
              isCompleted: isCompleted,
              isLocked: isLocked,
            );
          }).toList();

          // Get max level XP (for display: XP needed for next / max level XP)
          final maxLevel = levels.isNotEmpty ? levels.last.level : 10;
          final maxLevelData = levels.firstWhere(
            (l) => l.level == maxLevel,
            orElse: () => levels.last,
          );
          final maxLevelXP = maxLevelData.xpRequired;

          emit(LevelsState.loaded(
            levels: levelsWithState,
            currentLevel: currentLevel,
            currentPoints: totalXP, // Pass total XP, not points
            gameStats: gameStats,
            wallet: wallet,
            maxLevelXP: maxLevelXP, // Add max level XP for display
          ));
        },
      );
    } catch (e) {
      emit(LevelsState.error(e.toString()));
    }
  }

  Future<void> _onLoadUserLevel(LoadUserLevel event, Emitter<LevelsState> emit) async {
    add(const LevelsEvent.loadLevels());
  }
}

