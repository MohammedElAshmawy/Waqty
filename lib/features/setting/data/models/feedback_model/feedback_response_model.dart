import 'package:wqty/features/setting/domain/entities/feedback/feedback_response_model.dart';

class FeedbackResponseModel extends FeedbackResponse {
  const FeedbackResponseModel({
    required super.status,
    required super.message,
  });

  factory FeedbackResponseModel.fromJson(Map<String, dynamic> json) {
    return FeedbackResponseModel(
        status: json['status'], message: json['message']);
  }
}
