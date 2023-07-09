import 'package:wqty/setting/data/models/reviews_model/reviews_user_data_model.dart';
import 'package:wqty/setting/domain/entities/reviews/all_reviews_response.dart';

class AllReviewsResponseModel extends AllReviewsResponse{
  const AllReviewsResponseModel({required super.status, required super.data});



factory AllReviewsResponseModel.fromJson(Map<String, dynamic> json) => AllReviewsResponseModel(
  status: json["status"],
  data: ReviewsUserDataModel.fromJson(json["data"]),
);

}