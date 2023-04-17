import 'package:equatable/equatable.dart';

class SuccessResponse extends Equatable {
  final bool status;
  final String message;

  const SuccessResponse({
    required this.status,
    required this.message,
  });

  @override
  List<Object> get props => [status, message];
}
