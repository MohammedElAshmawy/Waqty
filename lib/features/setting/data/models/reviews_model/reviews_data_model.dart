import 'package:wqty/features/setting/data/models/reviews_model/review_model.dart';
import 'package:wqty/features/setting/domain/entities/reviews/reviews_data.dart';

class ReviewsDataModel extends ReviewsData {
  const ReviewsDataModel({required super.reviews});

  factory ReviewsDataModel.fromJson(Map<String, dynamic> json) => ReviewsDataModel(
        reviews: List<ReviewModel>.from(
            json["reviews"].map((x) => ReviewModel.fromJson(x))),
      );

}
