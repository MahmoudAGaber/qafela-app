import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievements_event.freezed.dart';

@freezed
class AchievementsEvent with _$AchievementsEvent {
  const factory AchievementsEvent.loadAchievements() = LoadAchievements;
  const factory AchievementsEvent.setTab({required bool showCompleted}) = SetTab;
}







