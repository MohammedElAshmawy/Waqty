import 'package:wqty/features/authentication/domain/entities/reset_password/reset_password_request.dart';

class ResetPasswordRequestModel extends ResetPasswordRequest {
  const ResetPasswordRequestModel({
    required super.email,
    required super.code,
    required super.password,
    required super.passwordConfirmation,
  });

  Map<String, dynamic> toJson() => {
        "email": email,
        "code": code,
        "password": password,
        "password_confirmation": passwordConfirmation,
      };
}
