import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/login/DataLogin.dart';
import 'package:wqty/authentication/domain/entities/login/LoginRequest.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_Login_response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class LoginWithEmailAndPasswordUseCase
    extends BaseUseCase<ErrorLoginResponse, DataLogin, LoginParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  LoginWithEmailAndPasswordUseCase(this.baseAuthenticationRepository);

  Future<Either<ErrorLoginResponse, DataLogin>> call(
      LoginParameter parameter) async {
    return await baseAuthenticationRepository.loginWithEmailAndPassword(
      LoginRequest(email: parameter.email, password: parameter.password),
    );
  }
}

class LoginParameter extends Equatable {
  final String email;
  final String password;

  const LoginParameter({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}
