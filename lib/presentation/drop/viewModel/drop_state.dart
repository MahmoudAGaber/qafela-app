import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'drop_state.freezed.dart';

@freezed
class DropState with _$DropState {
  const factory DropState.initial() = Initial;
  const factory DropState.loading() = Loading;
  const factory DropState.loaded({
    required DropSessionM dropSession,
    required List<DropItemM> dropItems,
    @Default(false) bool isParticipating,
    @Default(false) bool isPurchasing,
  }) = Loaded;
  const factory DropState.error(String message) = Error;
}
