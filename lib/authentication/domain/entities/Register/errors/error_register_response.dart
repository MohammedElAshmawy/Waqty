import 'package:equatable/equatable.dart';

class ErrorRegisterResponse extends Equatable {
  final bool status;
  final Message message;

  const ErrorRegisterResponse({
    required this.status,
    required this.message,
  });

  @override
  List<Object> get props => [
        status,
        message,
      ];
}

class Message {
 final List<String> email;

  const Message({
    required this.email,
  });
}
