import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/setting/domain/entities/account_information/account_information_response.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_get_review_data.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_feedback.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_model_update_password.dart';
import 'package:wqty/setting/domain/entities/get_review_data.dart';
import 'package:wqty/setting/domain/entities/feedback_request_model.dart';
import 'package:wqty/setting/domain/entities/feedback_response_model.dart';
import 'package:wqty/setting/domain/entities/update_password_response.dart';
import 'package:wqty/setting/domain/entities/update_password_request.dart';
import 'package:wqty/setting/domain/entities/update_profile/update_profile_response.dart';
import 'package:wqty/setting/domain/use_cases/update_profile_usecase.dart';


abstract class BaseSettingRepository{

 Future<Either<Failure,AccountInformationResponse>> getUserData();
 Future<Either<ErrorGetReviewData,GetReviewData>> getReviewData();
 Future<Either<UpdatePasswordErrorResponse,UpdatePasswordResponse>> updatePassword(UpdatePasswordRequest updatePasswordRequest);
 ///
 Future<Either<Failure,UpdateProfileResponse>> updateProfile(UpdateProfileParameter parameter);
 Future<Either<ErrorFeedbackResponse,FeedbackResponse>> giveFeedback(FeedbackRequest feedbackRequest);
}