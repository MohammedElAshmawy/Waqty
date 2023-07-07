import 'package:equatable/equatable.dart';

class FeedbackResponse extends Equatable{
  final bool status;
  final dynamic message;

  const FeedbackResponse({
    required this.status,
    required this.message
  });

  @override
  List<Object?> get props =>[status,message];

}