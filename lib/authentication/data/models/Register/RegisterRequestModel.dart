

import 'package:wqty/authentication/domain/entities/Register/RegisterRequest.dart';

class RegisterRequestModel extends RegisterRequest {
  const RegisterRequestModel({
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.countryCode,
    required super.phone,
    required super.password,
  });

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "country_code": countryCode,
        "phone": phone,
        "password": password
      };
}
