import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/setting/data/models/error_feedback_response_model.dart';
import 'package:wqty/setting/data/models/error_get_review_response_model.dart';
import 'package:wqty/setting/data/models/error_update_password_response_model.dart';
import 'package:wqty/setting/data/models/error_update_profile_response.dart';
import 'package:wqty/setting/data/models/feedback_request_model.dart';
import 'package:wqty/setting/data/models/feedback_response_model.dart';
import 'package:wqty/setting/data/models/get_review_data_model.dart';
import 'package:wqty/setting/data/models/get_user_data_model.dart';
import 'package:wqty/setting/data/models/update_password_request_model.dart';
import 'package:wqty/setting/data/models/update_password_response_model.dart';
import 'package:wqty/setting/data/models/update_profile_request_model.dart';
import 'package:wqty/setting/data/models/update_profile_response_model.dart';

abstract class BaseSettingRemoteDataSource{
  Future<Either<ErrorResponseModel,GetUserDataModel>> getUserData();
  Future<Either<ErrorGetReviewModel,GetReviewDataModel>> getReviewData();
  Future<Either<ErrorUpdatePasswordResponseModel, UpdatePasswordResponseModel>> updatePassword(oldPassword,newPassword,confirmationPassword);
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>> updateProfile(name,email,phone,location);
  Future<Either<ErrorFeedbackResponseModel, FeedbackResponseModel>> giveFeedback(rate,feedback);
}

class SettingRemoteDataSource implements BaseSettingRemoteDataSource{
  @override
  Future<Either<ErrorResponseModel,GetUserDataModel>> getUserData() async{
    const url=KApiConstant.baseUrl + KApiConstant.getUserDataUrl;
    final response =await http.get(
       Uri.parse(url),
     headers: {
       "Content-Type": "application/json",
       "Authorization": "Bearer ${KApiConstant.userToken}",

     },
   );
    if(response.statusCode==200){
      return Right(GetUserDataModel.fromJson(json.decode(response.body)));
    }
    else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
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
      print(response.body);
      return Right(GetReviewDataModel.fromJson(json.decode(response.body)));
    }else{
      return Left(ErrorGetReviewModel.fromJson(json.decode(response.body)));
    }
  }


  @override
  Future<Either<ErrorUpdatePasswordResponseModel, UpdatePasswordResponseModel>> updatePassword(oldPassword,newPassword,confirmationPassword) async{
    const url= KApiConstant.baseUrl + KApiConstant.updatePassword;
    final response= await http.post(Uri.parse(url),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${KApiConstant.userToken}",
        },
    body: json.encode(
        UpdatePasswordRequestModel(
        oldPassword: oldPassword,
        newPassword: newPassword,
        confirmationPassword: confirmationPassword).toJson(),
     )
    );
    if(response.statusCode==200){
      return Right(UpdatePasswordResponseModel.fromJson(json.decode(response.body)));
    }
    else if(response.statusCode==400) {
      return Left(ErrorUpdatePasswordResponseModel.fromJson(json.decode(response.body)));
    }else{
      return Left(ErrorUpdatePasswordResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>> updateProfile(name, email, phone, location) async{
    const url=KApiConstant.baseUrl + KApiConstant.updateProfile;
    final response=await http.post(Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        UpdateProfileRequestModel(
            name: name,
            email: email,
            phone: phone,
            location: location,
            )
      )
    );
    if(response.statusCode==200){
      return Right(UpdateProfileResponseModel.fromJson(json.decode(response.body)));
    }
    else{
      return Left(ErrorUpdateProfileResponseModel.fromJson(json.decode(response.body)));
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