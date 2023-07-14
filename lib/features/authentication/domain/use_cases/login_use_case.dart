import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/login/login.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class LoginWithEmailAndPasswordUseCase
    extends BaseUseCase<Failure, Login, LoginParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  LoginWithEmailAndPasswordUseCase(this.baseAuthenticationRepository);
@override
  Future<Either<Failure, Login>> call(
      LoginParameter parameter) async {
    return await baseAuthenticationRepository.loginWithEmailAndPassword(parameter);
  }
}

class LoginParameter extends Equatable {
  final String email;
  final String password;

  const LoginParameter({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}
