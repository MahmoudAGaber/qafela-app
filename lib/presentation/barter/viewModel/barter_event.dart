import 'package:freezed_annotation/freezed_annotation.dart';

part 'barter_event.freezed.dart';

@freezed
class BarterEvent with _$BarterEvent {
  const factory BarterEvent.loadBarter() = LoadBarter;
  const factory BarterEvent.selectItem1(String itemId) = SelectItem1;
  const factory BarterEvent.selectItem2(String itemId) = SelectItem2;
  const factory BarterEvent.clearSelection() = ClearSelection;
  const factory BarterEvent.confirmExchange() = ConfirmExchange;
  const factory BarterEvent.useResult(String historyId) = UseResult;
  const factory BarterEvent.setFilter(String filter) = SetFilter; // "all", "used", "unused"
  const factory BarterEvent.refreshBarter() = RefreshBarter;
}







