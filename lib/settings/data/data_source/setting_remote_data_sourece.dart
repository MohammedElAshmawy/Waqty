import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/Settings/data/models/error_update_password_response_model.dart';
import 'package:wqty/Settings/data/models/error_update_profile_response.dart';
import 'package:wqty/Settings/data/models/get_user_data_model.dart';
import 'package:wqty/Settings/data/models/update_password_request_model.dart';
import 'package:wqty/Settings/data/models/update_password_response_model.dart';
import 'package:wqty/Settings/data/models/update_profile_request_model.dart';
import 'package:wqty/Settings/data/models/update_profile_response_model.dart';

abstract class BaseSettingRemoteDataSource{
  Future<Either<ErrorResponseModel,GetUserDataModel>> getUserData();
  Future<Either<ErrorUpdatePasswordResponseModel, UpdatePasswordResponseModel>> updatePassword(oldPassword,newPassword,confirmationPassword);
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>> updateProfile(name,email,phone,location);
}

class SettingRemoteDataSource implements BaseSettingRemoteDataSource{
  @override
  Future<Either<ErrorResponseModel,GetUserDataModel>> getUserData() async{
    final url=KApiConstant.baseUrl + KApiConstant.getUserDataUrl;
    print("hi");
    final response =await http.get(
       Uri.parse(url),
     headers: {
       "Content-Type": "application/json",
       "Authorization": "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvcmVnaXN0ZXIiLCJpYXQiOjE2ODAwNjIzNzUsImV4cCI6MTY4MjY1NDM3NSwibmJmIjoxNjgwMDYyMzc1LCJqdGkiOiJMbklsTkQ4aEhkUU1BQkU3Iiwic3ViIjoiNTYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.IwnhaBch9pHqJaiq3bhx75Fs2WeC3wch2SdvaLpJDRw"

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
    final url= KApiConstant.baseUrl + KApiConstant.updatePassword;
    final response= await http.post(Uri.parse(url),
    headers: {
      "Content-Type": "application/json",
      "Authorization":"Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvcmVnaXN0ZXIiLCJpYXQiOjE2ODAwNjIzNzUsImV4cCI6MTY4MjY1NDM3NSwibmJmIjoxNjgwMDYyMzc1LCJqdGkiOiJMbklsTkQ4aEhkUU1BQkU3Iiwic3ViIjoiNTYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.IwnhaBch9pHqJaiq3bhx75Fs2WeC3wch2SdvaLpJDRw"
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
    }else {
      return Left(ErrorUpdatePasswordResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorUpdateProfileResponseModel, UpdateProfileResponseModel>> updateProfile(name, email, phone, location) async{
    final url=KApiConstant.baseUrl + KApiConstant.updateProfile;
    final response=await http.post(Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization":"Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvcmVnaXN0ZXIiLCJpYXQiOjE2ODAwNjIzNzUsImV4cCI6MTY4MjY1NDM3NSwibmJmIjoxNjgwMDYyMzc1LCJqdGkiOiJMbklsTkQ4aEhkUU1BQkU3Iiwic3ViIjoiNTYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.IwnhaBch9pHqJaiq3bhx75Fs2WeC3wch2SdvaLpJDRw"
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