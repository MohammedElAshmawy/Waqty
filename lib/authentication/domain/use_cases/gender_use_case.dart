import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/Register/gender_Response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class GenderMaleOrFemaleUseCase extends BaseUseCase<Failure,GenderResponse,GenderParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  GenderMaleOrFemaleUseCase(this.baseAuthenticationRepository);
  @override
  Future<Either<Failure, GenderResponse>> call(GenderParameter parameter) async {
    return await baseAuthenticationRepository.genderMaleOrFemale(parameter);
  }
}

class GenderParameter extends Equatable {
  final String gender;

  const GenderParameter({
    required this.gender,
  });

  @override
  List<Object> get props => [gender];
}
