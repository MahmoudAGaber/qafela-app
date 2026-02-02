import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'drop_history_state.freezed.dart';

@freezed
class DropHistoryState with _$DropHistoryState {
  const factory DropHistoryState.initial() = Initial;
  const factory DropHistoryState.loading() = Loading;
  const factory DropHistoryState.loaded({
    required List<CaravanM> caravans,
    required Map<String, bool> expandedCaravans,
    @Default('all') String currentFilter,
    required int totalPurchases,
    required int totalParticipations,
    required int totalCaravans,
  }) = Loaded;
  const factory DropHistoryState.error(String message) = Error;
}






