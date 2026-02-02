import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/models/model.dart';

part 'user_event.freezed.dart';

@freezed
class UserEvent with _$UserEvent {
  const factory UserEvent.getUser() = GetUser;
  const factory UserEvent.updateUser(UserM user) = UpdateUser;
  const factory UserEvent.logout() = Logout;
  const factory UserEvent.refreshUser() = RefreshUser;
}



