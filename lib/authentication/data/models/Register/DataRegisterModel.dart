
import 'package:wqty/authentication/data/models/Register/RegisterResponseModel.dart';
import 'package:wqty/authentication/domain/entities/Register/DataRegister.dart';

class DataRegisterModel extends DataRegister {
  const DataRegisterModel({
    required super.status,
    required super.message,
     required super.verifyCode,
     required super.user,
  });

  factory DataRegisterModel.fromJson(Map<String, dynamic> json) =>
      DataRegisterModel(
        status: json["status"],
        message: json["message"],
        verifyCode: json["verify_code"],
        user: RegisterResponseModel.fromJson(json["user"]),
      );
}
