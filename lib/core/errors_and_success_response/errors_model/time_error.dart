import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

class TimeError extends Failure {
  const TimeError({
    required super.message,
  });

  factory TimeError.fromJson(Map<String, dynamic> json) => TimeError(
    message: Message.fromJson(json["message"]).time[0],
  );
}

class Message extends Equatable {
  final List<String> time;

  const Message({
    required this.time,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    time: List<String>.from(json["time"].map((e) => e)),
  );

  @override
  List<Object?> get props => [time];
}
