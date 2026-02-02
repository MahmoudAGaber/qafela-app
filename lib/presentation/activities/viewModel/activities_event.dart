import 'package:freezed_annotation/freezed_annotation.dart';

part 'activities_event.freezed.dart';

@freezed
class ActivitiesEvent with _$ActivitiesEvent {
  const factory ActivitiesEvent.loadActivities() = LoadActivities;
  const factory ActivitiesEvent.refreshActivities() = RefreshActivities;
  const factory ActivitiesEvent.filterByType(String filterType) = FilterByType;
}






