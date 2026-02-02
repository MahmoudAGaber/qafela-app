import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/usecases/get_drop_items_usecase.dart';
import '../../../domain/usecases/get_qafala_usecase.dart';
import '../../../domain/usecases/buy_drop_item_usecase.dart';
import '../../../domain/usecases/participate_drop_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import '../../../domain/models/model.dart';
import 'drop_event.dart';
import 'drop_state.dart';

class DropBloc extends Bloc<DropEvent, DropState> {
  final GetDropItemsUseCase _getDropItemsUseCase;
  final GetQafalaUseCase _getQafalaUseCase;
  final BuyDropItemUseCase _buyDropItemUseCase;
  final ParticipateDropUseCase _participateDropUseCase;

  DropBloc(
    this._getDropItemsUseCase,
    this._getQafalaUseCase,
    this._buyDropItemUseCase,
    this._participateDropUseCase,
  ) : super(const DropState.initial()) {
    on<LoadDropSession>(_onLoadDropSession);
    on<RefreshDropSession>(_onRefreshDropSession);
    on<ParticipateInDrop>(_onParticipateInDrop);
    on<PurchaseItem>(_onPurchaseItem);
    on<LoadDropItems>(_onLoadDropItems);
  }

  Future<void> _onLoadDropSession(LoadDropSession event, Emitter<DropState> emit) async {
    emit(const DropState.loading());

    try {
      // Use qafala API instead of drop session
      final qafalaResult = await _getQafalaUseCase.execute(const NoParams());

      qafalaResult.fold(
        (failure) => emit(DropState.error(failure.message)),
        (qafala) {
          // Extract drop session from qafala.drop
          final dropSession = qafala.drop;
          // Extract items from qafala.drop.availableItems
          final dropItems = dropSession?.availableItems ?? [];
          
          if (dropSession != null) {
            emit(DropState.loaded(
              dropSession: dropSession,
              dropItems: dropItems,
              isParticipating: false,
              isPurchasing: false,
            ));
          } else {
            emit(DropState.error('لا توجد قافلة متاحة حالياً'));
          }
        },
      );
    } catch (e) {
      emit(DropState.error(e.toString()));
    }
  }

  Future<void> _onRefreshDropSession(RefreshDropSession event, Emitter<DropState> emit) async {
    add(const DropEvent.loadDropSession());
  }

  Future<void> _onParticipateInDrop(ParticipateInDrop event, Emitter<DropState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(isParticipating: true));

      final result = await _participateDropUseCase.execute(
        ParticipateDropParams(itemId: event.itemId),
      );
      result.fold(
        (failure) => emit(DropState.error(failure.message)),
        (updatedSession) {
          emit(currentState.copyWith(
            dropSession: updatedSession,
            isParticipating: false,
          ));
        },
      );
    }
  }

  Future<void> _onPurchaseItem(PurchaseItem event, Emitter<DropState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final dropId = currentState.dropSession.id;
      if (dropId.isEmpty || event.itemId.isEmpty) {
        emit(const DropState.error('بيانات العنصر غير صالحة'));
        return;
      }
      emit(currentState.copyWith(isPurchasing: true));

      final result = await _buyDropItemUseCase.execute(
        BuyDropItemParams(dropId: dropId, itemId: event.itemId),
      );
      result.fold(
        (failure) => emit(DropState.error(failure.message)),
        (purchase) {
          // Update the item in the list
          final updatedItems = currentState.dropItems.map((item) {
            if (item.id == event.itemId) {
              return item.copyWith(stock: purchase.stockLeft);
            }
            return item;
          }).toList();

          emit(currentState.copyWith(
            dropItems: updatedItems,
            isPurchasing: false,
          ));
        },
      );
    }
  }

  Future<void> _onLoadDropItems(LoadDropItems event, Emitter<DropState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _getDropItemsUseCase.execute(const NoParams());
      result.fold(
        (failure) => emit(DropState.error(failure.message)),
        (dropItems) {
          emit(currentState.copyWith(dropItems: dropItems));
        },
      );
    }
  }
}
