
import 'package:wqty/authentication/data/models/Token.dart';
import 'package:wqty/authentication/domain/entities/Register/Register_Response.dart';

class RegisterResponseModel extends RegisterResponse {
  const RegisterResponseModel({
    required super.id,
    required super.name,
    required super.email,
    required super.countryCode,
    required super.phone,
    super.gender,
    required super.token,
  });



factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
    RegisterResponseModel(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      countryCode: json["country_code"],
      phone: json["phone"],
      gender: json["gender"] == null? null : json["gender"],
      token: TokenModel.fromJson(json["token"]),
    );
}
