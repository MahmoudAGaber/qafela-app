import 'package:freezed_annotation/freezed_annotation.dart';

part 'barter_state.freezed.dart';

@freezed
class BarterState with _$BarterState {
  const factory BarterState.initial() = Initial;
  const factory BarterState.loading() = Loading;
  const factory BarterState.loaded({
    required List<BarterItemM> inventory,
    required List<BarterHistoryM> history,
    String? selectedItem1Id,
    String? selectedItem2Id,
    BarterItemM? resultItem,
    @Default("all") String filter, // "all", "used", "unused"
  }) = Loaded;
  const factory BarterState.error(String message) = Error;
}

// Barter Item Model
class BarterItemM {
  final String id;
  final String name;
  final String icon;
  final int quantity;
  final String rarity; // "common", "rare", "epic", "legendary"
  final int points;

  BarterItemM({
    required this.id,
    required this.name,
    required this.icon,
    required this.quantity,
    required this.rarity,
    required this.points,
  });
}

// Barter History Model
class BarterHistoryM {
  final String id;
  final BarterItemM result;
  final BarterItemM item1;
  final BarterItemM item2;
  final DateTime date;
  final bool used;

  BarterHistoryM({
    required this.id,
    required this.result,
    required this.item1,
    required this.item2,
    required this.date,
    required this.used,
  });
}







