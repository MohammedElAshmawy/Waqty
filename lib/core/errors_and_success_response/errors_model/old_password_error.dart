import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

class OldPasswordError extends Failure {
  const OldPasswordError({
    required super.message,
  });

  factory OldPasswordError.fromJson(Map<String, dynamic> json) {
    return OldPasswordError(
      message:
          MessageErrorOldPassword.fromJson(json["message"]).error.oldPassword,
    );
  }
}

class MessageErrorOldPassword extends Equatable {
  final OldPasswordData error;

  const MessageErrorOldPassword({
    required this.error,
  });

  factory MessageErrorOldPassword.fromJson(Map<String, dynamic> json) =>
      MessageErrorOldPassword(
        error: OldPasswordData.fromJson(json["error"]),
      );

  @override
  List<Object> get props => [error];
}

class OldPasswordData extends Equatable {
  final String oldPassword;

  const OldPasswordData({
    required this.oldPassword,
  });

  factory OldPasswordData.fromJson(Map<String, dynamic> json) =>
      OldPasswordData(
        oldPassword: json["oldPassword"],
      );

  @override
  List<Object> get props => [oldPassword];
}
