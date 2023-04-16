import 'package:wqty/authentication/domain/entities/login/LoginRequest.dart';

class LoginRequestModel extends LoginRequest {
  const LoginRequestModel({
    required super.email,
    required super.password,
  });

  Map<String, dynamic> toJson() => {"email": email, "password": password};
}
