import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/Register/DataRegister.dart';
import 'package:wqty/authentication/domain/entities/Register/RegisterRequest.dart';
import 'package:wqty/authentication/domain/entities/Register/errors/error_register_response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class RegisterUseCase extends BaseUseCase<ErrorRegisterResponse, DataRegister,
    RegisterParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  RegisterUseCase(this.baseAuthenticationRepository);

  Future<Either<ErrorRegisterResponse, DataRegister>> call(
      RegisterParameter parameter) async {
    return await baseAuthenticationRepository.register(
      RegisterRequest(
        firstName: parameter.firstName,
        lastName: parameter.lastName,
        email: parameter.email,
        countryCode: parameter.countryCode,
        phone: parameter.phone,
        password: parameter.password,
      ),
    );
  }
}

class RegisterParameter extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String countryCode;
  final String phone;
  final String password;

  const RegisterParameter({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.countryCode,
    required this.phone,
    required this.password,
  });

  @override
  List<Object> get props =>
      [firstName, lastName, email, countryCode, phone, password];
}
