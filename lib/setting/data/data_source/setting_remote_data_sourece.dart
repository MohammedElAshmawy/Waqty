import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/setting/data/models/error_update_password_response_model.dart';
import 'package:wqty/setting/data/models/error_update_profile_response.dart';
import 'package:wqty/setting/data/models/get_user_data_model.dart';
import 'package:wqty/setting/data/models/update_password_request_model.dart';
import 'package:wqty/setting/data/models/update_password_response_model.dart';
import 'package:wqty/setting/data/models/update_profile_request_model.dart';
import 'package:wqty/setting/data/models/update_profile_response_model.dart';

abstract class BaseSettingRemoteDataSource{
  Future<Either<ErrorResponseModel,GetUserDataModel>> getUserData();
  Future<Either<ErrorUpdatePasswordResponseModel, UpdatePasswordResponseModel>> updatePassword(oldPassword,newPassword,confirmationPassword);
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>> updateProfile(name,email,phone,location);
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
    print(response.body.toString());
    if(response.statusCode==200){
      return Right(GetUserDataModel.fromJson(json.decode(response.body)));
    }
    else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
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
}