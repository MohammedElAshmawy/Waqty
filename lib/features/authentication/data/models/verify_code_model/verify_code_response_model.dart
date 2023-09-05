import 'package:wqty/features/authentication/domain/entities/verify_code/verify_code_response.dart';

class VerifyCodeResponseModel extends VerifyCodeResponse {
  const VerifyCodeResponseModel({
    required super.status,
    required super.message,
  });

  factory VerifyCodeResponseModel.fromJson(Map<String, dynamic> json) =>
      VerifyCodeResponseModel(
        status: json["status"],
        message: json["message"],
      );
}
