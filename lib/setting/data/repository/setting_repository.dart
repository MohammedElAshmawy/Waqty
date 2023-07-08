import 'package:dartz/dartz.dart';
import 'package:wqty/setting/data/models/error_feedback_response_model.dart';
import 'package:wqty/setting/data/models/error_update_profile_response.dart';
import 'package:wqty/setting/data/models/feedback_response_model.dart';
import 'package:wqty/setting/data/models/get_user_data_model.dart';
import 'package:wqty/setting/data/models/update_profile_response_model.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_get_review_data.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_feedback.dart';
import 'package:wqty/setting/domain/entities/errors/get_review_data.dart';
import 'package:wqty/setting/domain/entities/feedback_request_model.dart';
import 'package:wqty/setting/domain/entities/feedback_response_model.dart';
import 'package:wqty/setting/domain/entities/update_profile_request.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/setting/data/data_source/setting_remote_data_sourece.dart';
import 'package:wqty/setting/data/models/error_update_password_response_model.dart';
import 'package:wqty/setting/data/models/update_password_response_model.dart';
import 'package:wqty/setting/domain/entities/update_password_request.dart';
import 'package:wqty/setting/domain/repository/base_setting_repository.dart';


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
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>>
  updateProfile(UpdateProfileRequest updateProfileRequest) async{
    return await baseSettingRemoteDataSource.updateProfile(
        updateProfileRequest.name,
        updateProfileRequest.email,
        updateProfileRequest.phone,
        updateProfileRequest.location
        );
  }

  @override
  Future<Either<ErrorFeedbackResponseModel, FeedbackResponseModel>> giveFeedback(FeedbackRequest feedbackRequest) async{
    return await baseSettingRemoteDataSource.giveFeedback(
        feedbackRequest.rate,
        feedbackRequest.feedback);
  }

  @override
  Future<Either<ErrorGetReviewData, GetReviewData>> getReviewData() async{
    return await baseSettingRemoteDataSource.getReviewData();
  }
}
