import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_feedback.dart';
import 'package:wqty/setting/domain/entities/feedback/feedback_request_model.dart';
import 'package:wqty/setting/domain/entities/feedback/feedback_response_model.dart';

import '../repository/base_setting_repository.dart';

class SendFeedBackUseCase extends BaseUseCase<ErrorFeedbackResponse,FeedbackResponse,SendFeedbackParameter>{
  final BaseSettingRepository baseSettingRepository;
  SendFeedBackUseCase(this.baseSettingRepository);

  @override
  Future<Either<ErrorFeedbackResponse, FeedbackResponse>> call(SendFeedbackParameter parameter) async {

    return baseSettingRepository.giveFeedback(
     FeedbackRequest(
         rate: parameter.rate,
         feedback: parameter.feedback)
    );
  }
}

class SendFeedbackParameter extends Equatable {
  final int rate;
  final String feedback;

  const SendFeedbackParameter({
    required this.rate,
    required this.feedback
  });

  @override
  List<Object> get props => [rate, feedback];
}