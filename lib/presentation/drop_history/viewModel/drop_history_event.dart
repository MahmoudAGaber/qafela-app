import 'package:freezed_annotation/freezed_annotation.dart';

part 'drop_history_event.freezed.dart';

@freezed
class DropHistoryEvent with _$DropHistoryEvent {
  const factory DropHistoryEvent.loadDropHistory() = LoadDropHistory;
  const factory DropHistoryEvent.refreshDropHistory() = RefreshDropHistory;
  const factory DropHistoryEvent.filterByStatus(String status) = FilterByStatus;
  const factory DropHistoryEvent.toggleCaravanExpansion(String caravanId) = ToggleCaravanExpansion;
}






