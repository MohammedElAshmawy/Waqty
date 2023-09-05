import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/email_error.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/message_error.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/old_password_error.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';

import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/setting/data/models/account_information_model/account_information_response_model.dart';
import 'package:wqty/features/setting/data/models/feedback_model/feedback_request_model.dart';
import 'package:wqty/features/setting/data/models/feedback_model/feedback_response_model.dart';
import 'package:wqty/features/setting/data/models/reviews_model/all_reviews_response_model.dart';
import 'package:wqty/features/setting/data/models/update_password_model/update_password_request_model.dart';
import 'package:wqty/features/setting/data/models/update_password_model/update_password_response_model.dart';
import 'package:wqty/features/setting/data/models/update_profile_model/update_profile_response_model.dart';
import 'package:wqty/features/setting/domain/use_cases/send_feedback_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/update_password_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/update_profile_use_case.dart';

abstract class BaseSettingRemoteDataSource{
  Future<Either<Failure,AccountInformationResponseModel>> getUserData();
  Future<Either<Failure,AllReviewsResponseModel>> getReviewData();
  Future<Either<Failure, UpdatePasswordResponseModel>> updatePassword(UpdatePasswordParameter parameter);
  Future<Either<Failure, UpdateProfileResponseModel>> updateProfile(UpdateProfileParameter parameter);
  Future<Either<Failure, FeedbackResponseModel>> sendFeedback(SendFeedbackParameter parameter);
}

class SettingRemoteDataSource implements BaseSettingRemoteDataSource{
  ApiConsumer apiConsumer;
  SettingRemoteDataSource({required this.apiConsumer});
  @override
  Future<Either<Failure, AccountInformationResponseModel>> getUserData() async {
    final response = await apiConsumer.get(
      EndPoints.settingGetUserDataUrl,
      {
        AppStrings.appAuthorization:
        "${AppStrings.appBearer} ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          AccountInformationResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  ///
  ///
  @override
  Future<Either<Failure, AllReviewsResponseModel>> getReviewData()async {
    final response = await apiConsumer.get(
      EndPoints.settingGetReviewsUrl,
      {
        AppStrings.appAuthorization:
        "${AppStrings.appBearer} ${KApiConstant.userToken}",
      },
    );
    if(response.statusCode==200){
      return Right(AllReviewsResponseModel.fromJson(json.decode(response.body)));
    }else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }



  @override
  Future<Either<Failure, UpdatePasswordResponseModel>> updatePassword(UpdatePasswordParameter parameter) async{
    final url= KApiConstant.settingUpdatePasswordDataUrl();
    final response= await http.post(Uri.parse(url),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${KApiConstant.userToken}",
        },
    body: json.encode(
        UpdatePasswordRequestModel(
        oldPassword: parameter.oldPassword,
        newPassword: parameter.newPassword,
        confirmationPassword: parameter.confirmationPassword,
        ).toJson(),
     )
    );
    if (response.statusCode == 200) {
      return Right(
          UpdatePasswordResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(OldPasswordError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }


  @override
  Future<Either<Failure, UpdateProfileResponseModel>> updateProfile(
      UpdateProfileParameter parameter) async {
    final url = KApiConstant.settingUpdateDataUrl();

    var request = http.MultipartRequest('POST', Uri.parse(url));
    request.headers.addAll({
      "Content-Type": "application/json",
      "Authorization": "Bearer ${KApiConstant.userToken}",
    });
    if (parameter.name != null) {
      request.fields['name'] = parameter.name!;
    }
    if (parameter.email != null) {
      request.fields['email'] = parameter.email!;
    }
    if (parameter.phone != null) {
      request.fields['phone'] = parameter.phone!;
    }
    if (parameter.location != null) {
      request.fields['address'] = parameter.location!;
    }
    if (parameter.photo != null) {
      request.files
          .add(await http.MultipartFile.fromPath('avtar', parameter.photo!));
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      return Right(
          UpdateProfileResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(EmailError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }





  @override
  Future<Either<Failure, FeedbackResponseModel>>sendFeedback(SendFeedbackParameter parameter)async {
    final url=KApiConstant.settingGiveFeedbackUrl();
    final response =await http.post(Uri.parse(url),
      headers: {
      "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        FeedbackRequestModel(
            rate:  parameter.rate,
            feedback: parameter.feedback,
        )
      )
    );
    if(response.statusCode==200){
      return Right(FeedbackResponseModel.fromJson(json.decode(response.body)));
    }else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    }  else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

}