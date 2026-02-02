import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/usecases/get_wallet_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import '../../../domain/repository/repository.dart';
import '../../../domain/models/model.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetWalletUseCase _getWalletUseCase;
  final Repository _repository;

  WalletBloc(
    this._getWalletUseCase,
    this._repository,
  ) : super(const WalletState.initial()) {
    on<LoadWallet>(_onLoadWallet);
    on<RefreshWallet>(_onRefreshWallet);
    on<LoadTransactions>(_onLoadTransactions);
    on<AddBalance>(_onAddBalance);
    on<DeductBalance>(_onDeductBalance);
    on<AddPoints>(_onAddPoints);
    on<DeductPoints>(_onDeductPoints);
  }

  Future<void> _onLoadWallet(LoadWallet event, Emitter<WalletState> emit) async {
    emit(const WalletState.loading());

    try {
      final results = await Future.wait([
        _getWalletUseCase.execute(const NoParams()),
        _repository.getTransactions(),
      ]);

      final walletResult = results[0] as Either<Failture, WalletM>;
      final transactionsResult = results[1] as Either<Failture, List<TransactionM>>;

      walletResult.fold(
        (failure) => emit(WalletState.error(failure.message)),
        (wallet) {
          transactionsResult.fold(
            (failure) => emit(WalletState.error(failure.message)),
            (transactions) {
              emit(WalletState.loaded(
                wallet: wallet,
                transactions: transactions,
                isLoadingMore: false,
              ));
            },
          );
        },
      );
    } catch (e) {
      emit(WalletState.error(e.toString()));
    }
  }

  Future<void> _onRefreshWallet(RefreshWallet event, Emitter<WalletState> emit) async {
    add(const WalletEvent.loadWallet());
  }

  Future<void> _onLoadTransactions(LoadTransactions event, Emitter<WalletState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(isLoadingMore: true));

      final result = await _repository.getTransactions();

      result.fold(
        (failure) => emit(WalletState.error(failure.message)),
        (transactions) {
          emit(currentState.copyWith(
            transactions: transactions,
            isLoadingMore: false,
          ));
        },
      );
    }
  }

  Future<void> _onAddBalance(AddBalance event, Emitter<WalletState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _repository.addBalance(event.amount, event.note);
      result.fold(
        (failure) => emit(WalletState.error(failure.message)),
        (updatedWallet) {
          emit(WalletState.loaded(
            wallet: updatedWallet,
            transactions: currentState.transactions,
            isLoadingMore: false,
          ));
        },
      );
    }
  }

  Future<void> _onDeductBalance(DeductBalance event, Emitter<WalletState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _repository.deductBalance(event.amount, event.note);
      result.fold(
        (failure) => emit(WalletState.error(failure.message)),
        (updatedWallet) {
          emit(WalletState.loaded(
            wallet: updatedWallet,
            transactions: currentState.transactions,
            isLoadingMore: false,
          ));
        },
      );
    }
  }

  Future<void> _onAddPoints(AddPoints event, Emitter<WalletState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _repository.addPoints(event.points);
      result.fold(
        (failure) => emit(WalletState.error(failure.message)),
        (updatedWallet) {
          emit(WalletState.loaded(
            wallet: updatedWallet,
            transactions: currentState.transactions,
            isLoadingMore: false,
          ));
        },
      );
    }
  }

  Future<void> _onDeductPoints(DeductPoints event, Emitter<WalletState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _repository.deductPoints(event.points);
      result.fold(
        (failure) => emit(WalletState.error(failure.message)),
        (updatedWallet) {
          emit(WalletState.loaded(
            wallet: updatedWallet,
            transactions: currentState.transactions,
            isLoadingMore: false,
          ));
        },
      );
    }
  }
}