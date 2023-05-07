import 'package:equatable/equatable.dart';

class ResetPasswordResponse extends Equatable {
  final bool status;
  final String message;

 const ResetPasswordResponse({
    required this.status,
    required this.message,
  });

  @override
  List<Object> get props => [status, message];
}
