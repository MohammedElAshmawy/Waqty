import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/features/setting/domain/entities/reviews/user_data.dart';

class UserDataModel extends UserData {
  const UserDataModel(
      {required super.id, required super.name, required super.photo});

  factory UserDataModel.fromJson(Map<String, dynamic> json) => UserDataModel(
        id: json["id"],
        name: json["name"],
        photo: KApiConstant.getImageFromApi(json["avtar"]),
      );
}
