import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/reset_password/resetet_password_response.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class ResetPasswordUseCase
    extends BaseUseCase<Failure, ResetPasswordResponse, ResetParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  ResetPasswordUseCase(this.baseAuthenticationRepository);

  @override
  Future<Either<Failure, ResetPasswordResponse>> call(
      ResetParameter parameter) async {
    return await baseAuthenticationRepository.resetPassword(parameter);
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
