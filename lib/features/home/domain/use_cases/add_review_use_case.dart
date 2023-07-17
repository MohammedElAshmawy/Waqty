import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/errors_and_success_response/success/success_response.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class AddReviewsForProviderUseCase
    extends BaseUseCase< SuccessResponseModel, AddReviewParameter> {
  final BaseHomeRepository baseHomeRepository;

  AddReviewsForProviderUseCase(this.baseHomeRepository);

  @override
  Future<Either<Failure, SuccessResponseModel>> call(
      AddReviewParameter parameter) async {
    return await baseHomeRepository.addReviewForProvider(parameter);
  }
}

class AddReviewParameter extends Equatable {
  final int providerId;
  final int rate;
  final String review;
  final int recommended;

  const AddReviewParameter({
    required this.providerId,
    required this.rate,
    required this.review,
    required this.recommended,
  });

  @override
  List<Object> get props => [providerId, rate, review, recommended];
}
