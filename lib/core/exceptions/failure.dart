import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
  });

  factory ServerFailure.fromJson(Map<String, dynamic> json) => ServerFailure(
        message: json["message"],
      );
}

class CashedFailure extends Failure {
  const CashedFailure({
    required super.message,
  });

  factory CashedFailure.fromJson(Map<String, dynamic>? json) => const CashedFailure(
    message: "not found",
  );
}
