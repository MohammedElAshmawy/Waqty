import 'package:equatable/equatable.dart';

class AddReviewRequest extends Equatable {
  final int providerId;
  final int rate;
  final String review;
  final int recommended;

  const AddReviewRequest({
    required this.providerId,
    required this.rate,
    required this.review,
    required this.recommended,
  });

  @override
  List<Object> get props => [providerId, rate, review, recommended];
}
