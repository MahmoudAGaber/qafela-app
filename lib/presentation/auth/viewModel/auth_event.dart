import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/network/requests.dart';

part 'auth_event.freezed.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.register(RegisterRequest request) = Register;
  const factory AuthEvent.login(LoginRequest request) = Login;
  const factory AuthEvent.logout() = Logout;
}



