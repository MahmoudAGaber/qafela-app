import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/models/model.dart';

part 'signup_state.freezed.dart';

@freezed
class SignupState with _$SignupState {
  const factory SignupState.initial() = Initial;
  const factory SignupState.loading() = Loading;
  const factory SignupState.success(UserM user) = Success;
  const factory SignupState.error(String message) = Error;
}



