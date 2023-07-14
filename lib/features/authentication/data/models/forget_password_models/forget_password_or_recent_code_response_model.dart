import 'package:wqty/features/authentication/domain/entities/forget_password/forget_password_or_recent_code_response.dart';

class ForgetPasswordOrRecentCodeResponseModel
    extends ForgetPasswordOrRecentCodeResponse {
  const ForgetPasswordOrRecentCodeResponseModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory ForgetPasswordOrRecentCodeResponseModel.fromJson(
          Map<String, dynamic> json) =>
      ForgetPasswordOrRecentCodeResponseModel(
        status: json["status"],
        message: json["message"],
        data:
            ForgetPasswordOrRecentCodeResponseDataModel.fromJson(json["data"]),
      );
}

class ForgetPasswordOrRecentCodeResponseDataModel
    extends ForgetPasswordOrRecentCodeResponseData {
  const ForgetPasswordOrRecentCodeResponseDataModel({
    required super.email,
    required super.name,
    required super.verifyCode,
  });

  factory ForgetPasswordOrRecentCodeResponseDataModel.fromJson(
          Map<String, dynamic> json) =>
      ForgetPasswordOrRecentCodeResponseDataModel(
        email: json["email"],
        name: json["name"],
        verifyCode: json["code"],
      );
}
