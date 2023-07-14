import 'package:wqty/features/authentication/data/models/person_data_model.dart';
import 'package:wqty/features/authentication/domain/entities/Register/data_register.dart';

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
        user: PersonDataModel.fromJson(json["user"]),
      );
}
