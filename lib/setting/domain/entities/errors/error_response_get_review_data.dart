import 'package:equatable/equatable.dart';

class ErrorGetReviewData extends Equatable{
  final dynamic status;
  final dynamic message;

  const ErrorGetReviewData({
    required this.status,
    required this.message
  });

  @override
  List<Object?> get props =>[status,message];

}