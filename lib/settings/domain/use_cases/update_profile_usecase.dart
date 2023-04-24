import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/Settings/domain/entities/errors/error_response_model_update_profile.dart';
import 'package:wqty/Settings/domain/entities/update_profile_request.dart';
import 'package:wqty/Settings/domain/entities/update_profile_response.dart';
import 'package:wqty/Settings/domain/repository/base_setting_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class UpdateProfileUseCase extends BaseUseCase<UpdateProfileErrorResponse,UpdateProfileResponse,UpdateProfileParameter>{
  final BaseSettingRepository baseSettingRepository;
  UpdateProfileUseCase(this.baseSettingRepository);

  @override
  Future<Either<UpdateProfileErrorResponse,UpdateProfileResponse>> call(UpdateProfileParameter parameter) async {
    return  baseSettingRepository.updateProfile(
      UpdateProfileRequest(
          name: parameter.name,
          email: parameter.email,
          phone: parameter.phone,
          location: parameter.location,
          )
    );
  }
}


class UpdateProfileParameter extends Equatable {
  final String name;
  final String email;
  final String phone;
  final String location;


  const UpdateProfileParameter({
    required this.name,
    required this.email,
    required this.phone,
    required this.location,

  });

  @override
  List<Object> get props => [name, email,phone, location];
}