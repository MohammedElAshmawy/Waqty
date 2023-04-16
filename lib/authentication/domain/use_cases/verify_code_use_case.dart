import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/Register/Verify_Code_Request.dart';
import 'package:wqty/authentication/domain/entities/Register/Verify_Code_Response.dart';
import 'package:wqty/authentication/domain/entities/Register/errors/error_verify_code_response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class VerifyCodeUseCAse extends BaseUseCase<ErrorVerifyCodeResponse,
    VerifyCodeResponse, VerifyCodeParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  VerifyCodeUseCAse(this.baseAuthenticationRepository);

  Future<Either<ErrorVerifyCodeResponse, VerifyCodeResponse>> call(
      VerifyCodeParameter parameter) async {
    return await baseAuthenticationRepository.verifyCodeTrueOrFalse(
      VerifyCodeRequest(verifyCode: parameter.code),
    );
  }
}

class VerifyCodeParameter extends Equatable {
  final String code;

  const VerifyCodeParameter({required this.code});

  @override
  List<Object> get props => [code];
}
