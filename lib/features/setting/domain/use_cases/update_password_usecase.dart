import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/features/setting/domain/entities/update_password/update_password_response.dart';
import 'package:wqty/features/setting/domain/repository/base_setting_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class UpdatePasswordUseCase extends BaseUseCase<Failure,UpdatePasswordResponse,UpdatePasswordParameter>{
  final BaseSettingRepository baseSettingRepository;
  UpdatePasswordUseCase(this.baseSettingRepository);

  @override
  Future<Either<Failure,UpdatePasswordResponse>> call(UpdatePasswordParameter parameter) async {
    return baseSettingRepository.updatePassword(parameter);
  }
}

class UpdatePasswordParameter extends Equatable {
  final String oldPassword;
  final String newPassword;
  final String confirmationPassword;

  const UpdatePasswordParameter({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmationPassword,
  });

  @override
  List<Object> get props => [oldPassword, newPassword,confirmationPassword];
}