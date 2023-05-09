import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

class EmailError extends Failure {
  const EmailError({
    required super.message,
  });

  factory EmailError.fromJson(Map<String, dynamic> json) => EmailError(
        message: Message.fromJson(json["message"]).email![0],
      );
}

class Message extends Equatable {
  final List<String>? email;

  const Message({
    required this.email,
  });

  factory Message.fromJson(Map<String, dynamic> json) =>
      Message(
        email: List<String>.from(json["email"].map((e) => e)),
      );

  @override
  List<Object?> get props => [email];

}
