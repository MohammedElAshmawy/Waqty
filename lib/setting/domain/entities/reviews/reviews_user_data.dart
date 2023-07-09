
import 'package:equatable/equatable.dart';
import 'package:wqty/setting/domain/entities/reviews/review_user_data.dart';
import 'package:wqty/setting/domain/entities/reviews/user_review.dart';

class ReviewsUserData extends Equatable {
  final List<UserReviews> reviews;

  const ReviewsUserData({
    required this.reviews,
  });

  @override
  List<Object?> get props => [reviews];

  //
  // factory ReviewsUserData.fromJson(Map<String, dynamic> json) => Data(
  //   reviews: List<ReviewsUserData>.from(json["reviews"].map((x) => Review.fromJson(x))),
  // );
  //
  // Map<String, dynamic> toJson() => {
  //   "reviews": List<dynamic>.from(reviews.map((x) => x.toJson())),
  // };
}
