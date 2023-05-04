import 'package:wqty/authentication/data/models/Token.dart';
import 'package:wqty/authentication/domain/entities/login/Login_person.dart';

class LoginPersonModel extends LoginPerson {
  const LoginPersonModel({
    required super.id,
    required super.name,
    required super.email,
    required super.countryCode,
    required super.phone,
    required super.token,
  });

  factory LoginPersonModel.fromJson(Map<String, dynamic> json) =>
      LoginPersonModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        countryCode: json["country_code"],
        phone: json["phone"],
        token: TokenModel.fromJson(json["token"]),
      );
}
