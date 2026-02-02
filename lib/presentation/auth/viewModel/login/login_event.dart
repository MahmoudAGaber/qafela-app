import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../data/network/requests.dart';

part 'login_event.freezed.dart';

@freezed
class LoginEvent with _$LoginEvent {
  const factory LoginEvent.login(LoginRequest request) = Login;
}



