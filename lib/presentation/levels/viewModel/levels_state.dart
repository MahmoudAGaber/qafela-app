import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'levels_state.freezed.dart';

@freezed
class LevelsState with _$LevelsState {
  const factory LevelsState.initial() = Initial;
  const factory LevelsState.loading() = Loading;
  const factory LevelsState.loaded({
    required List<LevelM> levels,
    required int currentLevel,
    required int currentPoints,
    GameStatsM? gameStats,
    WalletM? wallet,
    int? maxLevelXP,
  }) = Loaded;
  const factory LevelsState.error(String message) = Error;
}





