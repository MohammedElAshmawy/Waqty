import 'package:wqty/core/api/end_points.dart';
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
        photo: EndPoints.getImageFromApi(json["avtar"])!,
      );
  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "avtar": EndPoints.getImageFromShared(photo),
  };
}
