import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.loadProfile() = LoadProfile;
  const factory ProfileEvent.refreshProfile() = RefreshProfile;
  const factory ProfileEvent.updateProfile({
    required String username,
    required String fullName,
    required String email,
    String? phone,
    String? avatar,
  }) = UpdateProfile;
  const factory ProfileEvent.uploadAvatar(String imagePath) = UploadAvatar;
}
