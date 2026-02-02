import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'leaderboard_state.freezed.dart';

@freezed
class LeaderboardState with _$LeaderboardState {
  const factory LeaderboardState.initial() = Initial;
  const factory LeaderboardState.loading() = Loading;
  const factory LeaderboardState.loaded({
    required List<LeaderboardEntryM> leaderboard,
    required int userRank,
    required SeasonM season,
    required UserWeeklyRankM? userWeeklyRank,
    @Default(1) int currentPage,
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isWithdrawing,
  }) = Loaded;
  const factory LeaderboardState.error(String message) = Error;
}
