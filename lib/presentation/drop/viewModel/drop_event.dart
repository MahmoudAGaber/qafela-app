import 'package:freezed_annotation/freezed_annotation.dart';

part 'drop_event.freezed.dart';

@freezed
class DropEvent with _$DropEvent {
  const factory DropEvent.loadDropSession() = LoadDropSession;
  const factory DropEvent.refreshDropSession() = RefreshDropSession;
  const factory DropEvent.participateInDrop(String itemId) = ParticipateInDrop;
  const factory DropEvent.purchaseItem(String itemId) = PurchaseItem;
  const factory DropEvent.loadDropItems() = LoadDropItems;
}
