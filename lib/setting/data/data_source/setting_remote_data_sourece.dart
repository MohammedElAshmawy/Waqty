import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/errors/email_error.dart';
import 'package:wqty/core/network/errors/message_error.dart';
import 'package:wqty/core/network/errors/old_password_error.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/setting/data/models/account_information_model/account_information_response_model.dart';
import 'package:wqty/setting/data/models/error_feedback_response_model.dart';
import 'package:wqty/setting/data/models/error_get_review_response_model.dart';
import 'package:wqty/setting/data/models/feedback_request_model.dart';
import 'package:wqty/setting/data/models/feedback_response_model.dart';
import 'package:wqty/setting/data/models/get_review_data_model.dart';
import 'package:wqty/setting/data/models/update_password_model/update_password_request_model.dart';
import 'package:wqty/setting/data/models/update_password_model/update_password_response_model.dart';
import 'package:wqty/setting/data/models/update_profile_model/update_profile_response_model.dart';
import 'package:wqty/setting/domain/use_cases/update_password_usecase.dart';
import 'package:wqty/setting/domain/use_cases/update_profile_use_case.dart';

abstract class BaseSettingRemoteDataSource{
  Future<Either<Failure,AccountInformationResponseModel>> getUserData();
  Future<Either<ErrorGetReviewModel,GetReviewDataModel>> getReviewData();
  Future<Either<Failure, UpdatePasswordResponseModel>> updatePassword(UpdatePasswordParameter parameter);
  Future<Either<Failure, UpdateProfileResponseModel>> updateProfile(UpdateProfileParameter parameter);
  Future<Either<ErrorFeedbackResponseModel, FeedbackResponseModel>> giveFeedback(rate,feedback);
}

class SettingRemoteDataSource implements BaseSettingRemoteDataSource{
  @override
  Future<Either<Failure, AccountInformationResponseModel>> getUserData() async {
    final url = KApiConstant.settingGetUserDataUrl();
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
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

  @override
  Future<Either<ErrorGetReviewModel, GetReviewDataModel>> getReviewData()async {
    const url=KApiConstant.baseUrl + KApiConstant.getReviewData;
    final response= await http.get(Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvcmVnaXN0ZXIiLCJpYXQiOjE2ODg2MjU5NTAsIm5iZiI6MTY4ODYyNTk1MCwianRpIjoic0ZlYmF6RUZCQUZlMlZadSIsInN1YiI6IjEwNyIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.etfgRdG22IWzNXUk0A0AIU699f-r6_DayCPADoPWj64",
      },
    );
    if(response.statusCode==200){
      return Right(GetReviewDataModel.fromJson(json.decode(response.body)));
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
    print(response.body);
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
  Future<Either<ErrorFeedbackResponseModel, FeedbackResponseModel>> giveFeedback(rate, feedback)async {
    const url=KApiConstant.baseUrl + KApiConstant.giveFeedback;
    final response =await http.post(Uri.parse(url),
      headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvcmVnaXN0ZXIiLCJpYXQiOjE2ODg2MjU5NTAsIm5iZiI6MTY4ODYyNTk1MCwianRpIjoic0ZlYmF6RUZCQUZlMlZadSIsInN1YiI6IjEwNyIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.etfgRdG22IWzNXUk0A0AIU699f-r6_DayCPADoPWj64",
      },
      body: json.encode(
        FeedbackRequestModel(
            rate: rate,
            feedback: feedback
        )
      )
    );
    if(response.statusCode==200){
      return Right(FeedbackResponseModel.fromJson(json.decode(response.body)));
    }else{
      return Left(ErrorFeedbackResponseModel.fromJson(json.decode(response.body)));
    }
  }

}