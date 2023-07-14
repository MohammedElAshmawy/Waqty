import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/features/home/domain/entities/providers_details/review_user_data.dart';

class ReviewUserDataModel extends ReviewUserData {
  const ReviewUserDataModel({
    required super.id,
    required super.name,
    required super.photo,
  });

  factory ReviewUserDataModel.fromJson(Map<String, dynamic> json) =>
      ReviewUserDataModel(
        id: json["id"],
        name: json["name"],
        photo: KApiConstant.getImageFromApi(json["avtar"]),
      );
}
