import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/verify_code/verify_code_response.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class VerifyCodeUseCAse
    extends BaseUseCase<Failure, VerifyCodeResponse, VerifyCodeParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  VerifyCodeUseCAse(this.baseAuthenticationRepository);

  @override
  Future<Either<Failure, VerifyCodeResponse>> call(
      VerifyCodeParameter parameter) async {
    return await baseAuthenticationRepository.verifyCodeTrueOrFalse(parameter);
  }
}

class VerifyCodeParameter extends Equatable {
  final String code;

  const VerifyCodeParameter({required this.code});

  @override
  List<Object> get props => [code];
}
