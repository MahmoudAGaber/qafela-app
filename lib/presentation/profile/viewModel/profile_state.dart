import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/models/model.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = Initial;
  const factory ProfileState.loading() = Loading;
  const factory ProfileState.loaded({
    required UserM user,
    GameStatsM? gameStats,
    WalletM? wallet,
    @Default(false) bool isUpdating,
  }) = Loaded;
  const factory ProfileState.error(String message) = Error;
}
