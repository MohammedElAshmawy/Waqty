import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/setting/domain/entities/feedback/feedback_response_model.dart';

import '../repository/base_setting_repository.dart';

class SendFeedBackUseCase
    extends BaseUseCase<Failure, FeedbackResponse, SendFeedbackParameter> {
  final BaseSettingRepository baseSettingRepository;

  SendFeedBackUseCase(this.baseSettingRepository);

  @override
  Future<Either<Failure, FeedbackResponse>> call(
      SendFeedbackParameter parameter) async {
    return baseSettingRepository.sendFeedback(parameter);
  }
}

class SendFeedbackParameter extends Equatable {
  final int rate;
  final String feedback;

  const SendFeedbackParameter({required this.rate, required this.feedback});

  @override
  List<Object> get props => [rate, feedback];
}
