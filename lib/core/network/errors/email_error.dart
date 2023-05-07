import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

class EmailError extends Failure {
  const EmailError({
    required super.message,
  });

  factory EmailError.fromJson(Map<String, dynamic> json) =>
      EmailError(
        message: Message.fromJson(json["message"]).email![0],
            // Message.fromJson(json["message"]).code[0],
      );
}

class Message extends Equatable {
  final List<String>? email;
  final List<String>? code;

  const Message({
    required this.email,
    required this.code,
  });

  factory Message.fromJson(Map<String, dynamic> json) =>
      Message(
        email: List<String>.from(json["email"].map((e) => e)),
        code: List<String>.from(json["code"].map((e) => e)),
      );

  @override
  List<Object?> get props => [email, code];

}
