
import 'package:wqty/authentication/data/models/Token.dart';
import 'package:wqty/authentication/domain/entities/login/Login_Response.dart';

class LoginResponseModel extends LoginResponse {
  const LoginResponseModel({
    required super.id,
    required super.name,
    required super.email,
    required super.countryCode,
    required super.phone,
    required super.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        countryCode: json["country_code"],
        phone: json["phone"],
        token: TokenModel.fromJson(json["token"]),
      );
}
