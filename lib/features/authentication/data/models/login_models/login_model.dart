import 'package:wqty/features/authentication/data/models/person_data_model.dart';
import 'package:wqty/features/authentication/domain/entities/login/login.dart';

class LoginModel extends Login {
  const LoginModel({
    required super.status,
    required super.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        status: json["status"],
        data: PersonDataModel.fromJson(json["data"]),
      );
}
