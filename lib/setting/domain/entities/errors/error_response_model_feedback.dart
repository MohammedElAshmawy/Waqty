import 'package:equatable/equatable.dart';

class ErrorFeedbackResponse extends Equatable{
  final dynamic status;
  final dynamic message;

  const ErrorFeedbackResponse({
    required this.status,
    required this.message
  });

  @override
  List<Object?> get props =>[status,message];

}