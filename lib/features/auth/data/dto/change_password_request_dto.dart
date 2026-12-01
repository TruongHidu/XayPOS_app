import '../../domain/entities/change_password_input.dart';

class ChangePasswordRequestDto {
  const ChangePasswordRequestDto({
    required this.currentPassword,
    required this.newPassword,
    required this.confirmNewPassword,
  });

  factory ChangePasswordRequestDto.fromDomain(ChangePasswordInput input) {
    return ChangePasswordRequestDto(
      currentPassword: input.currentPassword,
      newPassword: input.newPassword,
      confirmNewPassword: input.confirmNewPassword,
    );
  }

  final String currentPassword;
  final String newPassword;
  final String confirmNewPassword;

  /// Strictly emits the 3 fields accepted by `POST /api/v1/auth/me/change-password`.
  Map<String, dynamic> toJson() => {
    'currentPassword': currentPassword,
    'newPassword': newPassword,
    'confirmNewPassword': confirmNewPassword,
  };
}
