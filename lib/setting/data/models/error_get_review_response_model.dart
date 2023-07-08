import 'package:wqty/setting/domain/entities/errors/error_response_get_review_data.dart';

class ErrorGetReviewModel extends ErrorGetReviewData{
  const ErrorGetReviewModel({
    required super.status,
    required super.message});


  factory ErrorGetReviewModel.fromJson(Map<String,dynamic> json){
    return ErrorGetReviewModel(
        status: json['status'],
        message:json ['message']
    );
  }

}