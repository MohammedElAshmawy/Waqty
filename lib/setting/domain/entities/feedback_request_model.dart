import 'package:equatable/equatable.dart';

class FeedbackRequest extends Equatable{

  final int rate;
  final String feedback;

  const FeedbackRequest({
    required this.rate,
    required this.feedback
});

  @override
  List<Object?> get props => [rate,feedback];

}