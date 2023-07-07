import 'package:wqty/setting/domain/entities/errors/error_response_model_feedback.dart';

class ErrorFeedbackResponseModel extends ErrorFeedbackResponse{
  const ErrorFeedbackResponseModel({required super.status, required super.message});


  factory ErrorFeedbackResponseModel.fromJson(Map<String,dynamic> json){
    return ErrorFeedbackResponseModel(
        status: json['status'],
        message:json ['message']
    );
  }
}