import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

class RegisterError extends Failure {
  const RegisterError({
    required super.message,
  });

  factory RegisterError.fromJson(Map<String, dynamic> json) => RegisterError(
    message: Message.fromJson(json["message"]).email![0],
  );
}

class Message extends Equatable {
  final List<String>? email;

  const Message({
    required this.email,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    email: List<String>.from(json["email"].map((e) => e)),
  );

  @override
  List<Object?> get props => [email];
}
