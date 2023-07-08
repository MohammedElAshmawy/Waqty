import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/setting/domain/entities/update_profile/update_profile_response.dart';
import 'package:wqty/setting/domain/repository/base_setting_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class UpdateProfileUseCase extends BaseUseCase<Failure,UpdateProfileResponse,UpdateProfileParameter>{
  final BaseSettingRepository baseSettingRepository;
  UpdateProfileUseCase(this.baseSettingRepository);

  @override
  Future<Either<Failure,UpdateProfileResponse>> call(UpdateProfileParameter parameter) async {
    return  baseSettingRepository.updateProfile(parameter);
  }
}


class UpdateProfileParameter extends Equatable {
  final String? name;
  final String? email;
  final String? phone;
  final String? location;
  final String? photo;


  const UpdateProfileParameter({
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.photo,

  });

  @override
  List<Object?> get props => [name, email,phone, location,photo];
}