import 'package:wqty/features/authentication/domain/entities/login/login_request_data.dart';

class LoginSendDataModel extends LoginSendData {
  const LoginSendDataModel({
    required super.email,
    required super.password,
  });

  Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
      };
}
