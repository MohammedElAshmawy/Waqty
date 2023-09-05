import 'package:wqty/features/authentication/domain/entities/reset_password/resetet_password_response.dart';

class ResetPasswordResponseModel extends ResetPasswordResponse {
  const ResetPasswordResponseModel({
    required super.status,
    required super.message,
  });

  factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) =>
      ResetPasswordResponseModel(
        status: json["status"],
        message: json["message"],
      );
}
