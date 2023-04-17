import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/reviews_by_provider/add_review_response_by_provider.dart';
import 'package:wqty/home/domain/entities/reviews_by_provider/add_reviews_by_provider.dart';
import 'package:wqty/home/domain/entities/success_response/success_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class AddReviewsForProviderUseCase
    extends BaseUseCase<ErrorResponse, SuccessResponse, AddReviewParameter> {
  final BaseHomeRepository baseHomeRepository;

  AddReviewsForProviderUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, SuccessResponse>> call(
      AddReviewParameter parameter) async {
    return await baseHomeRepository.addReviewForProvider(AddReviewRequest(
      providerId: parameter.providerId,
      rate: parameter.rate,
      review: parameter.review,
      recommended: parameter.recommended,
    ));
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
