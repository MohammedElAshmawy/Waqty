import 'package:wqty/features/authentication/domain/entities/forget_password/forget_password_or_recent_code_request.dart';

class ForgetPasswordOrRecentCodeRequestModel
    extends ForgetPasswordOrRecentCodeRequest {
  const ForgetPasswordOrRecentCodeRequestModel({
    required super.email,
  });

  Map<String, dynamic> toJson() => {
        "email": email,
      };
}
