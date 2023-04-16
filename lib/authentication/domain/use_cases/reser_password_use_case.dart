import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_resetet_password_response.dart';
import 'package:wqty/authentication/domain/entities/login/reset_password_request.dart';
import 'package:wqty/authentication/domain/entities/login/resetet_password_response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class ResetPasswordUseCase extends BaseUseCase<ErrorResetPasswordResponse,
    ResetPasswordResponse, ResetParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  ResetPasswordUseCase(this.baseAuthenticationRepository);

  Future<Either<ErrorResetPasswordResponse, ResetPasswordResponse>> call(ResetParameter parameter) async {
    return await baseAuthenticationRepository.resetPassword(
        ResetPasswordRequest(
            email: parameter.email,
            code:parameter.code,
            password: parameter.password,
            passwordConfirmation: parameter.passwordConfirmation));
  }
}

class ResetParameter extends Equatable {
  final String email;
  final String code;
  final String password;
  final String passwordConfirmation;

  const ResetParameter({
    required this.email,
    required this.code,
    required this.password,
    required this.passwordConfirmation,
  });

  @override
  List<Object> get props => [email, code, password, passwordConfirmation];
}
