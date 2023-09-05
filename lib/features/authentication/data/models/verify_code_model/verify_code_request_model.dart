import 'package:wqty/features/authentication/domain/entities/verify_code/verify_code_request.dart';

class VerifyCodeRequestModel extends VerifyCodeRequest {
  const VerifyCodeRequestModel({
    required super.verifyCode,
  });

  Map<String, dynamic> toJson() => {
        "code": verifyCode,
      };
}
