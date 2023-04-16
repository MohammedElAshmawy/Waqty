

import 'package:wqty/authentication/domain/entities/Register/Verify_Code_Response.dart';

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