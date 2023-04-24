import 'package:equatable/equatable.dart';

class ErrorResponseModelGetUserData extends Equatable{
  final String message;

  ErrorResponseModelGetUserData({required this.message});

  @override
  List<Object?> get props => [message];
}