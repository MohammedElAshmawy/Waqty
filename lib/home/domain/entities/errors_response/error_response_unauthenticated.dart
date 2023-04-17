import 'package:equatable/equatable.dart';

class ErrorResponse extends Equatable {
  final String message;

  const ErrorResponse({
    required this.message,
  });

  @override
  List<Object> get props => [ message];
}


