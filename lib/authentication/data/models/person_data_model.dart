import 'package:wqty/authentication/data/models/token_model.dart';
import 'package:wqty/authentication/domain/entities/person_data.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_constant.dart';

class PersonDataModel extends PersonData {
  const PersonDataModel({
    required super.id,
    required super.name,
    required super.email,
    required super.countryCode,
    required super.gender,
    required super.phone,
    required super.image,
    required super.token,
  });

  factory PersonDataModel.fromJson(Map<String, dynamic> json) =>
      PersonDataModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        countryCode: json["country_code"],
        gender: json["gender"].toString(),
        phone: json["phone"],
        ///
        image: json['avtar']==null?null:KApiConstant.getImageFromApi(json['avtar']),
        token: TokenModel.fromJson(json["token"]),
      );
}
