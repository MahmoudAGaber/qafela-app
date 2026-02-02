import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_event.freezed.dart';

@freezed
class LeaderboardEvent with _$LeaderboardEvent {
  const factory LeaderboardEvent.loadLeaderboard({int? limit}) = LoadLeaderboard;
  const factory LeaderboardEvent.refreshLeaderboard() = RefreshLeaderboard;
  const factory LeaderboardEvent.loadMoreLeaderboard() = LoadMoreLeaderboard;
  const factory LeaderboardEvent.getUserRank() = GetUserRank;
  const factory LeaderboardEvent.withdrawWeeklyPoints() = WithdrawWeeklyPoints;
}
