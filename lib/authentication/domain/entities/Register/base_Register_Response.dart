import 'package:equatable/equatable.dart';

abstract class BaseRegisterResponse extends Equatable {
  final bool status;
  final String message;

  const BaseRegisterResponse({
    required this.status,
    required this.message,
  });

  @override
  List<Object?> get props ;
}
