import 'package:wqty/features/setting/domain/entities/feedback/feedback_request_model.dart';

class FeedbackRequestModel extends FeedbackRequest{
  const FeedbackRequestModel({
    required super.rate,
    required super.feedback});

  Map<String,dynamic> toJson()=>{
    "rate": rate,
    "feedback": feedback,
  };

}