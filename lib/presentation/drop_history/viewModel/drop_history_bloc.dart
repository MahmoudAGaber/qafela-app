import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/model.dart';
import '../../../domain/usecases/get_drop_history_usecase.dart';
import '../../../domain/usecases/get_drop_purchases_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import 'drop_history_event.dart';
import 'drop_history_state.dart';

class DropHistoryBloc extends Bloc<DropHistoryEvent, DropHistoryState> {
  final GetDropHistoryUseCase _getDropHistoryUseCase;
  final GetDropPurchasesUseCase _getDropPurchasesUseCase;

  DropHistoryBloc(
    this._getDropHistoryUseCase,
    this._getDropPurchasesUseCase,
  ) : super(const DropHistoryState.initial()) {
    on<LoadDropHistory>(_onLoadDropHistory);
    on<RefreshDropHistory>(_onRefreshDropHistory);
    on<FilterByStatus>(_onFilterByStatus);
    on<ToggleCaravanExpansion>(_onToggleCaravanExpansion);
  }

  Future<void> _onLoadDropHistory(
    LoadDropHistory event,
    Emitter<DropHistoryState> emit,
  ) async {
    emit(const DropHistoryState.loading());

    try {
      final historyResult = await _getDropHistoryUseCase.execute(const NoParams());
      final caravans = await historyResult.fold(
        (_) async => <CaravanM>[],
        (entries) async {
          final items = <CaravanM>[];
          for (final entry in entries) {
            final purchases = entry.participated
                ? (await _getDropPurchasesUseCase.execute(
                    GetDropPurchasesParams(dropId: entry.id),
                  ))
                    .fold(
                    (_) => <DropPurchaseEntryM>[],
                    (list) => list,
                  )
                : <DropPurchaseEntryM>[];
            final caravanItems = purchases.map((purchase) {
              final title = purchase.item?.title ?? 'عنصر';
              return CaravanItemM(
                id: purchase.itemId,
                name: title,
                points: purchase.pointsGained,
                stock: purchase.qty,
                maxStock: purchase.qty,
                icon: purchase.item?.visualId ?? 'gift',
              );
            }).toList();

            items.add(CaravanM(
              id: entry.id,
              name: entry.name,
              dateTime: entry.endsAt,
              status: entry.status == 'completed' ? 'finished' : entry.status,
              icon: _slotToIcon(entry.slot),
              items: caravanItems,
              totalParticipants: 0,
              userJoined: entry.participated,
              userPurchases: purchases.map((p) => p.itemId).toList(),
            ));
          }
          return items;
        },
      );
      
      final totalPurchases = caravans
          .where((c) => c.userJoined && c.userPurchases != null)
          .fold<int>(0, (sum, c) => sum + (c.userPurchases?.length ?? 0));
      
      final totalParticipations = caravans.where((c) => c.userJoined).length;
      final totalCaravans = caravans.length;

      emit(DropHistoryState.loaded(
        caravans: caravans,
        expandedCaravans: {},
        currentFilter: 'all',
        totalPurchases: totalPurchases,
        totalParticipations: totalParticipations,
        totalCaravans: totalCaravans,
      ));
    } catch (e) {
      emit(DropHistoryState.error(e.toString()));
    }
  }

  Future<void> _onRefreshDropHistory(
    RefreshDropHistory event,
    Emitter<DropHistoryState> emit,
  ) async {
    add(const DropHistoryEvent.loadDropHistory());
  }

  void _onFilterByStatus(
    FilterByStatus event,
    Emitter<DropHistoryState> emit,
  ) {
    state.maybeWhen(
      loaded: (caravans, expandedCaravans, currentFilter, totalPurchases, totalParticipations, totalCaravans) {
        emit(DropHistoryState.loaded(
          caravans: caravans,
          expandedCaravans: expandedCaravans,
          currentFilter: event.status,
          totalPurchases: totalPurchases,
          totalParticipations: totalParticipations,
          totalCaravans: totalCaravans,
        ));
      },
      orElse: () {},
    );
  }

  void _onToggleCaravanExpansion(
    ToggleCaravanExpansion event,
    Emitter<DropHistoryState> emit,
  ) {
    state.maybeWhen(
      loaded: (caravans, expandedCaravans, currentFilter, totalPurchases, totalParticipations, totalCaravans) {
        final newExpanded = Map<String, bool>.from(expandedCaravans);
        newExpanded[event.caravanId] = !(expandedCaravans[event.caravanId] ?? false);
        
        emit(DropHistoryState.loaded(
          caravans: caravans,
          expandedCaravans: newExpanded,
          currentFilter: currentFilter,
          totalPurchases: totalPurchases,
          totalParticipations: totalParticipations,
          totalCaravans: totalCaravans,
        ));
      },
      orElse: () {},
    );
  }

  String _slotToIcon(String slot) {
    switch (slot) {
      case 'morning':
        return 'sun';
      case 'evening':
        return 'moon';
      case 'random':
        return 'hourglass';
      case 'noon':
        return 'explore';
      default:
        return 'explore';
    }
  }
}



