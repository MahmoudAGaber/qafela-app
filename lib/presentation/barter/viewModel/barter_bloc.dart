import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/model.dart';
import '../../../domain/usecases/get_inventory_usecase.dart';
import '../../../domain/usecases/get_barter_history_usecase.dart';
import '../../../domain/usecases/get_barter_recipes_usecase.dart';
import '../../../domain/usecases/preview_barter_usecase.dart';
import '../../../domain/usecases/confirm_barter_usecase.dart';
import '../../../domain/usecases/use_barter_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import 'barter_event.dart';
import 'barter_state.dart';

class BarterBloc extends Bloc<BarterEvent, BarterState> {
  final GetInventoryUseCase _getInventoryUseCase;
  final GetBarterHistoryUseCase _getBarterHistoryUseCase;
  final GetBarterRecipesUseCase _getBarterRecipesUseCase;
  final PreviewBarterUseCase _previewBarterUseCase;
  final ConfirmBarterUseCase _confirmBarterUseCase;
  final UseBarterUseCase _useBarterUseCase;
  List<RecipeM> _recipes = [];

  BarterBloc(
    this._getInventoryUseCase,
    this._getBarterHistoryUseCase,
    this._getBarterRecipesUseCase,
    this._previewBarterUseCase,
    this._confirmBarterUseCase,
    this._useBarterUseCase,
  ) : super(const BarterState.initial()) {
    on<LoadBarter>(_onLoadBarter);
    on<SelectItem1>(_onSelectItem1);
    on<SelectItem2>(_onSelectItem2);
    on<ClearSelection>(_onClearSelection);
    on<ConfirmExchange>(_onConfirmExchange);
    on<UseResult>(_onUseResult);
    on<SetFilter>(_onSetFilter);
    on<RefreshBarter>(_onRefreshBarter);
  }

  Future<void> _onLoadBarter(LoadBarter event, Emitter<BarterState> emit) async {
    emit(const BarterState.loading());

    try {
      final inventoryResult = await _getInventoryUseCase.execute(const NoParams());
      final historyResult = await _getBarterHistoryUseCase.execute(const NoParams());
      final recipesResult = await _getBarterRecipesUseCase.execute(const NoParams());

      final inventory = inventoryResult.fold(
        (_) => <BarterItemM>[],
        (items) => _mapInventoryToBarter(items),
      );
      final history = historyResult.fold(
        (_) => <BarterHistoryM>[],
        (items) => _mapHistoryToBarter(items),
      );
      _recipes = recipesResult.fold(
        (_) => <RecipeM>[],
        (items) => _mapRecipes(items),
      );

      emit(BarterState.loaded(
        inventory: inventory,
        history: history,
        filter: "all",
      ));
    } catch (e) {
      emit(BarterState.error(e.toString()));
    }
  }

  Future<void> _onSelectItem1(SelectItem1 event, Emitter<BarterState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(
        selectedItem1Id: event.itemId,
        resultItem: null,
      ));
      await _previewSelection(event.itemId, currentState.selectedItem2Id, emit);
    }
  }

  Future<void> _onSelectItem2(SelectItem2 event, Emitter<BarterState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(
        selectedItem2Id: event.itemId,
        resultItem: null,
      ));
      await _previewSelection(currentState.selectedItem1Id, event.itemId, emit);
    }
  }

  void _onClearSelection(ClearSelection event, Emitter<BarterState> emit) {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(
        selectedItem1Id: null,
        selectedItem2Id: null,
        resultItem: null,
      ));
    }
  }

  Future<void> _onConfirmExchange(ConfirmExchange event, Emitter<BarterState> emit) async {
    final currentState = state;
    if (currentState is! Loaded) return;

    if (currentState.selectedItem1Id == null || currentState.selectedItem2Id == null) {
      emit(BarterState.error("يرجى اختيار عنصرين للمقايضة"));
      return;
    }

    if (currentState.resultItem == null) {
      emit(BarterState.error("لا يمكن إجراء هذه المقايضة"));
      return;
    }

    try {
      final result = await _confirmBarterUseCase.execute(
        BarterPairParams(
          item1Key: currentState.selectedItem1Id!,
          item2Key: currentState.selectedItem2Id!,
        ),
      );
      await result.fold(
        (failure) async {
          emit(BarterState.error(failure.message));
        },
        (confirmed) async {
          final previewInventory = _applyBarterExchange(
            inventory: currentState.inventory,
            item1Id: currentState.selectedItem1Id!,
            item2Id: currentState.selectedItem2Id!,
            resultItem: _mapBarterItem(confirmed, 1),
          );
          emit(currentState.copyWith(
            inventory: previewInventory,
            selectedItem1Id: null,
            selectedItem2Id: null,
            resultItem: null,
          ));
          final inventoryResult = await _getInventoryUseCase.execute(const NoParams());
          final historyResult = await _getBarterHistoryUseCase.execute(const NoParams());
          final inventory = inventoryResult.fold(
            (_) => currentState.inventory,
            (items) => _mapInventoryToBarter(items),
          );
          final history = historyResult.fold(
            (_) => currentState.history,
            (items) => _mapHistoryToBarter(items),
          );
          emit(currentState.copyWith(
            inventory: inventory,
            history: history,
            selectedItem1Id: null,
            selectedItem2Id: null,
            resultItem: null,
          ));
        },
      );
    } catch (e) {
      emit(BarterState.error(e.toString()));
    }
  }

  Future<void> _onUseResult(UseResult event, Emitter<BarterState> emit) async {
    final currentState = state;
    if (currentState is! Loaded) return;

    try {
      final historyItem = currentState.history.firstWhere(
        (h) => h.id == event.historyId,
      );
      final result = await _useBarterUseCase.execute(
        UseBarterParams(key: historyItem.result.id),
      );
      await result.fold(
        (failure) async {
          emit(BarterState.error(failure.message));
        },
        (_) async {
          final inventoryResult = await _getInventoryUseCase.execute(const NoParams());
          final historyResult = await _getBarterHistoryUseCase.execute(const NoParams());
          final inventory = inventoryResult.fold(
            (_) => currentState.inventory,
            (items) => _mapInventoryToBarter(items),
          );
          final history = historyResult.fold(
            (_) => currentState.history,
            (items) => _mapHistoryToBarter(items),
          );
          emit(currentState.copyWith(
            inventory: inventory,
            history: history,
          ));
        },
      );
    } catch (e) {
      emit(BarterState.error(e.toString()));
    }
  }

  void _onSetFilter(SetFilter event, Emitter<BarterState> emit) {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(filter: event.filter));
    }
  }

  Future<void> _onRefreshBarter(RefreshBarter event, Emitter<BarterState> emit) async {
    add(const BarterEvent.loadBarter());
  }

  Future<void> _previewSelection(
    String? item1Id,
    String? item2Id,
    Emitter<BarterState> emit,
  ) async {
    final currentState = state;
    if (currentState is! Loaded) return;
    if (item1Id == null || item2Id == null) return;
    if (item1Id == item2Id) return;

    final result = await _previewBarterUseCase.execute(
      BarterPairParams(item1Key: item1Id, item2Key: item2Id),
    );
    result.fold(
      (_) {},
      (item) {
        emit(currentState.copyWith(resultItem: _mapBarterItem(item, 1)));
      },
    );
  }

  List<BarterItemM> _mapInventoryToBarter(List<InventoryItemM> items) {
    return items
        .where((item) => item.kind == 'barter' && item.qty > 0)
        .map((item) => BarterItemM(
              id: item.typeKey ?? item.itemId ?? '',
              name: item.title,
              icon: item.icon ?? '📦',
              quantity: item.qty,
              rarity: item.rarity ?? 'common',
              points: item.points,
            ))
        .toList();
  }

  List<BarterHistoryM> _mapHistoryToBarter(List<BarterHistoryEntryM> entries) {
    return entries.map((entry) {
      final input1 = entry.inputs.isNotEmpty ? entry.inputs[0] : null;
      final input2 = entry.inputs.length > 1 ? entry.inputs[1] : null;
      return BarterHistoryM(
        id: entry.id,
        result: _mapBarterItem(entry.result, 1),
        item1: input1 != null ? _mapBarterItem(input1, 1) : _fallbackItem(),
        item2: input2 != null ? _mapBarterItem(input2, 1) : _fallbackItem(),
        date: entry.createdAt,
        used: entry.used,
      );
    }).toList();
  }

  List<RecipeM> _mapRecipes(List<BarterRecipeM> recipes) {
    return recipes.map((recipe) {
      final input1 = recipe.inputs.isNotEmpty ? recipe.inputs[0] : null;
      final input2 = recipe.inputs.length > 1 ? recipe.inputs[1] : null;
      return RecipeM(
        item1: input1 != null ? _mapBarterItem(input1, 0) : _fallbackItem(),
        item2: input2 != null ? _mapBarterItem(input2, 0) : _fallbackItem(),
        result: _mapBarterItem(recipe.result, 1),
      );
    }).toList();
  }

  BarterItemM _mapBarterItem(BarterItemMetaM item, int quantity) {
    return BarterItemM(
      id: item.key,
      name: item.name,
      icon: item.icon ?? '📦',
      quantity: quantity,
      rarity: item.rarity ?? 'common',
      points: item.points,
    );
  }

  BarterItemM _fallbackItem() {
    return BarterItemM(
      id: 'unknown',
      name: 'عنصر',
      icon: '📦',
      quantity: 0,
      rarity: 'common',
      points: 0,
    );
  }

  List<BarterItemM> _applyBarterExchange({
    required List<BarterItemM> inventory,
    required String item1Id,
    required String item2Id,
    required BarterItemM resultItem,
  }) {
    final updated = <BarterItemM>[];
    BarterItemM? existingResult;

    for (final item in inventory) {
      if (item.id == item1Id || item.id == item2Id) {
        final nextQty = item.quantity - 1;
        if (nextQty > 0) {
          updated.add(BarterItemM(
            id: item.id,
            name: item.name,
            icon: item.icon,
            quantity: nextQty,
            rarity: item.rarity,
            points: item.points,
          ));
        }
        continue;
      }
      if (item.id == resultItem.id) {
        existingResult = item;
        continue;
      }
      updated.add(item);
    }

    if (existingResult != null) {
      updated.add(BarterItemM(
        id: existingResult.id,
        name: existingResult.name,
        icon: existingResult.icon,
        quantity: existingResult.quantity + 1,
        rarity: existingResult.rarity,
        points: existingResult.points,
      ));
    } else {
      updated.add(resultItem);
    }

    return updated;
  }

  // Get all available recipes for UI display
  List<RecipeM> getRecipes() {
    return _recipes;
  }
}

// Recipe Model for UI display
class RecipeM {
  final BarterItemM item1;
  final BarterItemM item2;
  final BarterItemM result;

  RecipeM({
    required this.item1,
    required this.item2,
    required this.result,
  });
}


