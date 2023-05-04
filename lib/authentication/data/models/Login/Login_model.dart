import 'package:wqty/authentication/data/models/Login/Login_person_model.dart';
import 'package:wqty/authentication/domain/entities/login/Login.dart';

class LoginModel extends Login {
  const LoginModel({
    required super.status,
    required super.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        status: json["status"],
        data: LoginPersonModel.fromJson(json["data"]),
      );
}
