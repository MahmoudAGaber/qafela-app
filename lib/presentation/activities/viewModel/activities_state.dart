import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'activities_state.freezed.dart';

@freezed
class ActivitiesState with _$ActivitiesState {
  const factory ActivitiesState.initial() = Initial;
  const factory ActivitiesState.loading() = Loading;
  const factory ActivitiesState.loaded({
    required List<ActivityM> activities,
    @Default('all') String currentFilter,
  }) = Loaded;
  const factory ActivitiesState.error(String message) = Error;
}






