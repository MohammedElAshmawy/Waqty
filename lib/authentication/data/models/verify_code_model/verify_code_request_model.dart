
import 'package:wqty/authentication/domain/entities/verify_code/Verify_Code_Request.dart';

class VerifyCodeRequestModel extends VerifyCodeRequest {
  const VerifyCodeRequestModel({
    required super.verifyCode,
  });

  Map<String, dynamic> toJson() => {
        "code": verifyCode,
      };
}
