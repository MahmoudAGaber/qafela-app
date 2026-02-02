import 'package:freezed_annotation/freezed_annotation.dart';

part 'levels_event.freezed.dart';

@freezed
class LevelsEvent with _$LevelsEvent {
  const factory LevelsEvent.loadLevels() = LoadLevels;
  const factory LevelsEvent.loadUserLevel() = LoadUserLevel;
}







