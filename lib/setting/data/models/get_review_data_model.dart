import 'package:wqty/setting/domain/entities/errors/get_review_data.dart';

class GetReviewDataModel extends GetReviewData{
  const GetReviewDataModel({
    required super.id,
    required super.userID,
    required super.rate,
    required super.feedback,
    required super.createdAt});

  factory GetReviewDataModel.fromJson(Map<String,dynamic> json){
    return GetReviewDataModel(
        id: json['date']['reviews']['id'],
        userID: json['date']['reviews']['user_id'],
        rate: json['date']['reviews']['rate'],
        feedback: json['date']['reviews']['feedback'],
        createdAt: json['date']['reviews']['created_at']);
  }
}