import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/features/setting/domain/entities/account_information/account_information_data.dart';

class AccountInformationDataModel extends AccountInformationData {
  const AccountInformationDataModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.photo,
    required super.address,
    required super.gender,
  });

  factory AccountInformationDataModel.fromJson(Map<String, dynamic> json) =>
      AccountInformationDataModel(
          id: json["id"],
          name: json["name"],
          email: json["email"],
          phone: json["phone"],
          photo: json["avtar"] ==null? null : KApiConstant.getImageFromApi( json["avtar"]),
          address: json["address"],
          gender: json["gender"],
      );
}
