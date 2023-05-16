import 'package:wqty/home/data/models/providers_details_models/review_user_data_model.dart';
import 'package:wqty/home/domain/entities/providers_details/reviews.dart';

class ReviewsModel extends Reviews {
  const ReviewsModel({
    required super.id,
    required super.providerId,
    required super.rate,
    required super.description,
    required super.user,
    required super.createdAt,
  });
  factory ReviewsModel.fromJson(Map<String, dynamic> json) =>
      ReviewsModel(
        id:json["id"],
        providerId: json["provider_id"],
        rate: json["rate"],
        description:json["review"],
        user: ReviewUserDataModel.fromJson(json["user"]),
        createdAt: json["created_at"],
      );
}