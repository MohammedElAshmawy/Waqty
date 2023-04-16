import 'package:equatable/equatable.dart';

class ResetPasswordRequest extends Equatable {
  final String email;
  final String code;
  final String password;
  final String passwordConfirmation;

  const ResetPasswordRequest({required this.email,
    required this.code,
    required this.password,
    required this.passwordConfirmation,
  });

  @override
  List<Object> get props => [email, code, password, passwordConfirmation];
}
