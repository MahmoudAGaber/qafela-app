import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/usecases/get_drop_items_usecase.dart';
import '../../../domain/usecases/get_weekly_leaderboard_usecase.dart';
import '../../../domain/usecases/get_wallet_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import '../../../domain/models/model.dart';
import '../../../domain/repository/repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetDropItemsUseCase _getDropItemsUseCase;
  final GetWeeklyLeaderboardUseCase _getWeeklyLeaderboardUseCase;
  final GetWalletUseCase _getWalletUseCase;
  final Repository _repository;

  HomeBloc(
    this._getDropItemsUseCase,
    this._getWeeklyLeaderboardUseCase,
    this._getWalletUseCase,
    this._repository,
  ) : super(const HomeState.initial()) {
    on<LoadData>(_onLoadData);
    on<RefreshData>(_onRefreshData);
    on<LoadMoreLeaderboard>(_onLoadMoreLeaderboard);
    on<ParticipateInDrop>(_onParticipateInDrop);
    on<UpdateUserStats>(_onUpdateUserStats);
  }

  Future<void> _onLoadData(LoadData event, Emitter<HomeState> emit) async {
    emit(const HomeState.loading());

    try {
      // Load all data in parallel
      final results = await Future.wait([
        _repository.getUser(),
        _getWalletUseCase.execute(const NoParams()),
        _getDropItemsUseCase.execute(const NoParams()),
        _getWeeklyLeaderboardUseCase.execute(const GetWeeklyLeaderboardParams(limit: 10)), // Always get top 10 for display
        _repository.getLastWeekWinner(),
        _repository.getCurrentDropSession(),
        _repository.getGameStats(),
      ]);

      // Extract data - all results are Either<Failture, T>
      final userResult = results[0] as Either<Failture, UserM>;
      final walletResult = results[1] as Either<Failture, WalletM>;
      final dropItemsResult = results[2] as Either<Failture, List<DropItemM>>;
      final weeklyLeaderboardResult = results[3] as Either<Failture, WeeklyLeaderboardM>;
      final lastWeekWinnerResult = results[4] as Either<Failture, LastWeekWinnerM?>;
      final dropSessionResult = results[5] as Either<Failture, DropSessionM>;
      final gameStatsResult = results[6] as Either<Failture, GameStatsM>;

      userResult.fold(
        (failure) => emit(HomeState.error(failure.message)),
        (user) {
          walletResult.fold(
            (failure) => emit(HomeState.error(failure.message)),
            (wallet) {
              dropItemsResult.fold(
                (failure) => emit(HomeState.error(failure.message)),
                (dropItems) {
                  weeklyLeaderboardResult.fold(
                    (failure) => emit(HomeState.error(failure.message)),
                    (weeklyLeaderboard) {
                      lastWeekWinnerResult.fold(
                        (failure) => emit(HomeState.error(failure.message)),
                        (lastWeekWinner) {
                          dropSessionResult.fold(
                            (failure) => emit(HomeState.error(failure.message)),
                            (dropSession) {
                              gameStatsResult.fold(
                                (failure) => emit(HomeState.error(failure.message)),
                                (gameStats) {
                                  // Extract leaderboard entries from weekly leaderboard
                                  final leaderboard = weeklyLeaderboard.top;
                                  emit(HomeState.loaded(
                                    user: user,
                                    wallet: wallet,
                                    dropItems: dropItems,
                                    leaderboard: leaderboard,
                                    weeklyLeaderboard: weeklyLeaderboard,
                                    lastWeekWinner: lastWeekWinner,
                                    dropSession: dropSession,
                                    gameStats: gameStats,
                                    currentPage: 1,
                                    hasMore: leaderboard.length >= 20,
                                    isLoadingMore: false,
                                  ));
                                },
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                },
              );
            },
          );
        },
      );
    } catch (e) {
      emit(HomeState.error(e.toString()));
    }
  }

  Future<void> _onRefreshData(RefreshData event, Emitter<HomeState> emit) async {
    add(const HomeEvent.loadData());
  }

  Future<void> _onLoadMoreLeaderboard(LoadMoreLeaderboard event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is Loaded && currentState.hasMore && !currentState.isLoadingMore) {
      emit(currentState.copyWith(isLoadingMore: true));

      final result = await _getWeeklyLeaderboardUseCase.execute(
        GetWeeklyLeaderboardParams(limit: currentState.leaderboard.length + 10),
      );
      result.fold(
        (failure) => emit(HomeState.error(failure.message)),
        (newWeeklyLeaderboard) {
          final updatedLeaderboard = [...currentState.leaderboard, ...newWeeklyLeaderboard.top];
          emit(currentState.copyWith(
            leaderboard: updatedLeaderboard,
            weeklyLeaderboard: newWeeklyLeaderboard,
            currentPage: currentState.currentPage + 1,
            hasMore: newWeeklyLeaderboard.top.length >= 10,
            isLoadingMore: false,
          ));
        },
      );
    }
  }

  Future<void> _onParticipateInDrop(ParticipateInDrop event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _repository.participateInDrop(event.itemId);
      result.fold(
        (failure) => emit(HomeState.error(failure.message)),
        (updatedSession) {
          emit(currentState.copyWith(dropSession: updatedSession));
        },
      );
    }
  }

  Future<void> _onUpdateUserStats(UpdateUserStats event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final results = await Future.wait([
        _repository.getUser(),
        _getWalletUseCase.execute(const NoParams()),
        _repository.getGameStats(),
      ]);

      final userResult = results[0] as Either<Failture, UserM>;
      final walletResult = results[1] as Either<Failture, WalletM>;
      final gameStatsResult = results[2] as Either<Failture, GameStatsM>;

      userResult.fold(
        (failure) => emit(HomeState.error(failure.message)),
        (user) {
          walletResult.fold(
            (failure) => emit(HomeState.error(failure.message)),
            (wallet) {
              gameStatsResult.fold(
                (failure) => emit(HomeState.error(failure.message)),
                (gameStats) {
                  emit(currentState.copyWith(
                    user: user,
                    wallet: wallet,
                    gameStats: gameStats,
                  ));
                },
              );
            },
          );
        },
      );
    }
  }
}
