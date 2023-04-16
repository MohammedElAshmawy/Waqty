import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_forget_password_or_resent_code.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_request.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class ForgetPasswordOrRecentCodeUseCase extends BaseUseCase<
    ErrorForgetPasswordOrRecentCodeResponse,
    ForgetPasswordOrRecentCodeResponse,
    ForgetPasswordParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  ForgetPasswordOrRecentCodeUseCase(this.baseAuthenticationRepository);

  Future<
      Either<ErrorForgetPasswordOrRecentCodeResponse,
          ForgetPasswordOrRecentCodeResponse>> call(
      ForgetPasswordParameter parameter) async {
    return await baseAuthenticationRepository.forgetPasswordOrRecentCode(
        ForgetPasswordOrRecentCodeRequest(email: parameter.email));
  }
}

class ForgetPasswordParameter extends Equatable {
  final String email;

  const ForgetPasswordParameter({
    required this.email,
  });

  @override
  List<Object> get props => [email];
}
