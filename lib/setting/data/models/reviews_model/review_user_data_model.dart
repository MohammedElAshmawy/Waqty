import 'package:wqty/setting/domain/entities/reviews/review_user_data.dart';

class ReviewUserDataModel extends UserReviewData{
  const ReviewUserDataModel({
    required super.id,
    required super.name,
    required super.photo});



factory ReviewUserDataModel.fromJson(Map<String, dynamic> json) => ReviewUserDataModel(
  id: json["id"],
  name: json["name"],
  photo: json["avtar"],
);
}