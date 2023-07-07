import 'package:equatable/equatable.dart';

class ErrorResponseModelGetUserData extends Equatable{
  final String message;

  const ErrorResponseModelGetUserData({required this.message});

  @override
  List<Object?> get props => [message];
}