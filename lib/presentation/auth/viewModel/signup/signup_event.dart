import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../data/network/requests.dart';

part 'signup_event.freezed.dart';

@freezed
class SignupEvent with _$SignupEvent {
  const factory SignupEvent.signup(RegisterRequest request) = Signup;
}



