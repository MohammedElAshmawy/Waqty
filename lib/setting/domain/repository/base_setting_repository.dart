import 'package:dartz/dartz.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_get_review_data.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_feedback.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_update_password.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_update_profile.dart';
import 'package:wqty/setting/domain/entities/errors/get_review_data.dart';
import 'package:wqty/setting/domain/entities/feedback_request_model.dart';
import 'package:wqty/setting/domain/entities/feedback_response_model.dart';
import 'package:wqty/setting/domain/entities/update_password_response.dart';
import 'package:wqty/setting/domain/entities/update_profile_request.dart';
import 'package:wqty/setting/domain/entities/update_profile_response.dart';
import 'package:wqty/setting/domain/entities/user_data_entities.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/setting/domain/entities/update_password_request.dart';


abstract class BaseSettingRepository{

 Future<Either<ErrorResponseModel,GetUserDataEntities>> getUserData();
 Future<Either<ErrorGetReviewData,GetReviewData>> getReviewData();
 Future<Either<UpdatePasswordErrorResponse,UpdatePasswordResponse>> updatePassword(UpdatePasswordRequest updatePasswordRequest);
 Future<Either<UpdateProfileErrorResponse,UpdateProfileResponse>> updateProfile(UpdateProfileRequest updateProfileRequest);
 Future<Either<ErrorFeedbackResponse,FeedbackResponse>> giveFeedback(FeedbackRequest feedbackRequest);
}