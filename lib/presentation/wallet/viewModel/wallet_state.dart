import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'wallet_state.freezed.dart';

@freezed
class WalletState with _$WalletState {
  const factory WalletState.initial() = Initial;
  const factory WalletState.loading() = Loading;
  const factory WalletState.loaded({
    required WalletM wallet,
    required List<TransactionM> transactions,
    @Default(false) bool isLoadingMore,
  }) = Loaded;
  const factory WalletState.error(String message) = Error;
}
