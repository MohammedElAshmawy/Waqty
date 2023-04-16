import 'package:wqty/home/domain/entities/reviews_by_provider/add_review_response_by_provider.dart';

class AddReviewResponseModel extends AddReviewResponse {
  const AddReviewResponseModel({
    required super.status,
    required super.message,
  });

  factory AddReviewResponseModel.fromJson(Map<String, dynamic> json) =>
      AddReviewResponseModel(
        status: json["status"],
        message: json["message"],
      );
}
