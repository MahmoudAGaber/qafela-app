import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'achievements_state.freezed.dart';

@freezed
class AchievementsState with _$AchievementsState {
  const factory AchievementsState.initial() = Initial;
  const factory AchievementsState.loading() = Loading;
  const factory AchievementsState.loaded({
    required List<AchievementM> completedAchievements,
    required List<ChallengeM> upcomingChallenges,
    required int totalAchievements,
    required int completedCount,
    @Default(true) bool showCompleted,
  }) = Loaded;
  const factory AchievementsState.error(String message) = Error;
}







