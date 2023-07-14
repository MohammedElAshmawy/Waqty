import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/forget_password/forget_password_or_recent_code_response.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class ForgetPasswordOrRecentCodeUseCase extends BaseUseCase<Failure,
    ForgetPasswordOrRecentCodeResponse, ForgetPasswordParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  ForgetPasswordOrRecentCodeUseCase(this.baseAuthenticationRepository);

  @override
  Future<Either<Failure, ForgetPasswordOrRecentCodeResponse>> call(
      ForgetPasswordParameter parameter) async {
    return await baseAuthenticationRepository
        .forgetPasswordOrRecentCode(parameter);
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
