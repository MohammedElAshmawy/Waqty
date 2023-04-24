import 'package:dartz/dartz.dart';
import 'package:wqty/Settings/data/models/error_update_profile_response.dart';
import 'package:wqty/Settings/data/models/get_user_data_model.dart';
import 'package:wqty/Settings/data/models/update_profile_response_model.dart';
import 'package:wqty/Settings/domain/entities/update_profile_request.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/Settings/data/data_source/setting_remote_data_sourece.dart';
import 'package:wqty/Settings/data/models/error_update_password_response_model.dart';
import 'package:wqty/Settings/data/models/update_password_response_model.dart';
import 'package:wqty/Settings/domain/entities/update_password_request.dart';
import 'package:wqty/Settings/domain/repository/base_setting_repository.dart';


class SettingRepository extends BaseSettingRepository{
   final BaseSettingRemoteDataSource baseSettingRemoteDataSource;
   SettingRepository(this.baseSettingRemoteDataSource);

  @override
  Future<Either<ErrorResponseModel,GetUserDataModel>> getUserData() async{
   return await baseSettingRemoteDataSource.getUserData();
  }

  @override
  Future<Either<ErrorUpdatePasswordResponseModel, UpdatePasswordResponseModel>> updatePassword(UpdatePasswordRequest updatePasswordRequest)async {
    return await baseSettingRemoteDataSource.updatePassword(
        updatePasswordRequest.oldPassword,
        updatePasswordRequest.newPassword,
        updatePasswordRequest.confirmationPassword);
  }

  @override
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>> updateProfile(UpdateProfileRequest updateProfileRequest) async{
    return await baseSettingRemoteDataSource.updateProfile(
        updateProfileRequest.name,
        updateProfileRequest.email,
        updateProfileRequest.phone,
        updateProfileRequest.location
        );
  }


}
