import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/Register/data_register.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class RegisterUseCase
    extends BaseUseCase<Failure, DataRegister, RegisterParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  RegisterUseCase(this.baseAuthenticationRepository);

  @override
  Future<Either<Failure, DataRegister>> call(
      RegisterParameter parameter) async {
    return await baseAuthenticationRepository.register(parameter);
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
