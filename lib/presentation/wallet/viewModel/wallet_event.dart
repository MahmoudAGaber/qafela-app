import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_event.freezed.dart';

@freezed
class WalletEvent with _$WalletEvent {
  const factory WalletEvent.loadWallet() = LoadWallet;
  const factory WalletEvent.refreshWallet() = RefreshWallet;
  const factory WalletEvent.addBalance(double amount, String note) = AddBalance;
  const factory WalletEvent.deductBalance(double amount, String note) = DeductBalance;
  const factory WalletEvent.addPoints(double points) = AddPoints;
  const factory WalletEvent.deductPoints(double points) = DeductPoints;
  const factory WalletEvent.loadTransactions() = LoadTransactions;
  const factory WalletEvent.addTransaction({
    required String type,
    required double amount,
    required String item,
    String? method,
  }) = AddTransaction;
}
