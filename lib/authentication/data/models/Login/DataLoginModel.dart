import 'package:wqty/authentication/data/models/Login/LoginResponseModel.dart';
import 'package:wqty/authentication/domain/entities/login/DataLogin.dart';

class DataLoginModel extends DataLogin {
  const DataLoginModel({
    required super.status,
    required super.data,
  });

  factory DataLoginModel.fromJson(Map<String, dynamic> json) => DataLoginModel(
        status: json["status"],
        data: LoginResponseModel.fromJson(json["data"]),

      );
}
