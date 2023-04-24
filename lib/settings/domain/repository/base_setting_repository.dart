import 'package:dartz/dartz.dart';
import 'package:wqty/Settings/domain/entities/errors/error_response_model_update_password.dart';
import 'package:wqty/Settings/domain/entities/errors/error_response_model_update_profile.dart';
import 'package:wqty/Settings/domain/entities/update_password_response.dart';
import 'package:wqty/Settings/domain/entities/update_profile_request.dart';
import 'package:wqty/Settings/domain/entities/update_profile_response.dart';
import 'package:wqty/Settings/domain/entities/user_data_entities.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/Settings/domain/entities/update_password_request.dart';


abstract class BaseSettingRepository{

 Future<Either<ErrorResponseModel,GetUserDataEntities>> getUserData();
 Future<Either<UpdatePasswordErrorResponse,UpdatePasswordResponse>> updatePassword(UpdatePasswordRequest updatePasswordRequest);
 Future<Either<UpdateProfileErrorResponse,UpdateProfileResponse>> updateProfile(UpdateProfileRequest updateProfileRequest);
}