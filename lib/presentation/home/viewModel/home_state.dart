import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = Initial;
  const factory HomeState.loading() = Loading;
  const factory HomeState.loaded({
    required UserM user,
    required WalletM wallet,
    required List<DropItemM> dropItems,
    required List<LeaderboardEntryM> leaderboard,
    required WeeklyLeaderboardM? weeklyLeaderboard,
    required LastWeekWinnerM? lastWeekWinner,
    required DropSessionM dropSession,
    required GameStatsM gameStats,
    @Default(1) int currentPage,
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,
  }) = Loaded;
  const factory HomeState.error(String message) = Error;
}
