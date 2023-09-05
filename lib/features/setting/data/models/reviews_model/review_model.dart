import 'package:wqty/features/setting/data/models/reviews_model/user_data_model.dart';
import 'package:wqty/features/setting/domain/entities/reviews/review.dart';

class ReviewModel extends Review{
  const ReviewModel({
    required super.id,
    required super.rate,
    required super.feedback,
    required super.createdAt,
    required super.user});



factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
  id: json["id"] ,
  rate: json["rate"],
  feedback: json["feedback"],
  createdAt: json["created_at"],
  user: UserDataModel.fromJson(json["user"]),
);

}