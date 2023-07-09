import 'package:wqty/setting/data/models/reviews_model/review_user_data_model.dart';
import 'package:wqty/setting/domain/entities/reviews/user_review.dart';

class UserReviewsModel extends UserReviews{
  const UserReviewsModel({
    required super.id,
    required super.rate,
    required super.feedback,
    required super.createdAt,
    required super.user});



factory UserReviewsModel.fromJson(Map<String, dynamic> json) => UserReviewsModel(
  id: json["id"],
  rate: json["rate"],
  feedback: json["feedback"],
  createdAt: json["created_at"],
  user: ReviewUserDataModel.fromJson(json["user"]),
);

}