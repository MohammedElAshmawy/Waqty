import 'package:wqty/features/setting/data/models/reviews_model/reviews_data_model.dart';
import 'package:wqty/features/setting/domain/entities/reviews/all_reviews_response.dart';

class AllReviewsResponseModel extends AllReviewsResponse{
  const AllReviewsResponseModel({required super.status, required super.data});



factory AllReviewsResponseModel.fromJson(Map<String, dynamic> json) => AllReviewsResponseModel(
  status: json["status"],
  data: ReviewsDataModel.fromJson(json["data"]),
);

}