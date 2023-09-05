import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/features/setting/domain/entities/reviews/user_data.dart';

class UserDataModel extends UserData {
  const UserDataModel(
      {required super.id, required super.name, required super.photo});

  factory UserDataModel.fromJson(Map<String, dynamic> json) => UserDataModel(
        id: json["id"],
        name: json["name"],
        photo: EndPoints.getImageFromApi(json["avtar"])!,
      );
}
