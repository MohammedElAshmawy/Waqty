import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/Settings/domain/entities/errors/error_response_model_update_password.dart';
import 'package:wqty/Settings/domain/entities/update_password_request.dart';
import 'package:wqty/Settings/domain/entities/update_password_response.dart';
import 'package:wqty/Settings/domain/repository/base_setting_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class UpdatePasswordUseCase extends BaseUseCase<UpdatePasswordErrorResponse,UpdatePasswordResponse,UpdatePasswordParameter>{
  final BaseSettingRepository baseSettingRepository;
  UpdatePasswordUseCase(this.baseSettingRepository);

  Future<Either<UpdatePasswordErrorResponse,UpdatePasswordResponse>> call(UpdatePasswordParameter parameter) async {
    return baseSettingRepository.updatePassword(
      UpdatePasswordRequest(
          oldPassword: parameter.oldPassword,
          newPassword: parameter.newPassword,
          confirmationPassword: parameter.confirmationPassword)
    );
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