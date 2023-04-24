import 'package:wqty/Settings/domain/entities/user_data_entities.dart';

class GetUserDataModel extends GetUserDataEntities{
  const GetUserDataModel({
    required super.avatar,
    required super.name,
    required super.email,
    required super.phone,
    required super.address,
    required super.gender});

  factory GetUserDataModel.fromJson(Map<String,dynamic> json){
    return GetUserDataModel(
        avatar: json['message']['user']['avatar'],
        name: json['message']['user']['name'],
        email: json['message']['user']['email'],
        phone: json['message']['user']['phone'],
        address: json['message']['user']['address'],
        gender: json['message']['user']['gender']
    );
  }
}