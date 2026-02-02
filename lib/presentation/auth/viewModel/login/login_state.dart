import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/models/model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = Initial;
  const factory LoginState.loading() = Loading;
  const factory LoginState.success(UserM user) = Success;
  const factory LoginState.error(String message) = Error;
}



