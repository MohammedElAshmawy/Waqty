import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

class CodeError extends Failure {
  const CodeError({
    required super.message,
  });

  factory CodeError.fromJson(Map<String, dynamic> json) => CodeError(
        message: Message.fromJson(json["message"]).code![0],
      );
}

class Message extends Equatable {
  final List<String>? code;

  const Message({
    required this.code,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        code: List<String>.from(json["code"].map((e) => e)),
      );

  @override
  List<Object?> get props => [code];
}
