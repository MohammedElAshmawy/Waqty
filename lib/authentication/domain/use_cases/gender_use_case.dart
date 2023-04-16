import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/Register/errors/error_gender_response.dart';
import 'package:wqty/authentication/domain/entities/Register/gender_Request.dart';
import 'package:wqty/authentication/domain/entities/Register/gender_Response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class GenderMaleOrFemaleUseCase extends BaseUseCase<ErrorGenderResponse,GenderResponse,GenderParameter> {
  final BaseAuthenticationRepository baseAuthenticationRepository;

  GenderMaleOrFemaleUseCase(this.baseAuthenticationRepository);

  Future<Either<ErrorGenderResponse, GenderResponse>> call(GenderParameter parameter) async {
    return await baseAuthenticationRepository.genderMaleOrFemale(
      GenderRequest(gender: parameter.gender),
    );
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
