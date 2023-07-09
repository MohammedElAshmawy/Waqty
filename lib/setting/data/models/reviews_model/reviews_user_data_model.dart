import 'package:wqty/setting/data/models/reviews_model/user_review_model.dart';
import 'package:wqty/setting/domain/entities/reviews/reviews_user_data.dart';

class ReviewsUserDataModel extends ReviewsUserData {
  const ReviewsUserDataModel({required super.reviews});

  factory ReviewsUserDataModel.fromJson(Map<String, dynamic> json) => ReviewsUserDataModel(
        reviews: List<UserReviewsModel>.from(
            json["reviews"].map((x) => UserReviewsModel.fromJson(x))),
      );

}
