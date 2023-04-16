import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/authentication/data/models/Login/DataLoginModel.dart';
import 'package:wqty/authentication/data/models/Login/LoginRequestModel.dart';
import 'package:wqty/authentication/data/models/Login/error/error_Login_response_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_forget_password_or_resent_code_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_reset_password_model.dart';
import 'package:wqty/authentication/data/models/Login/forget_password_or_recent_code_request_model.dart';
import 'package:wqty/authentication/data/models/Login/forget_password_or_recent_code_response_model.dart';
import 'package:wqty/authentication/data/models/Login/reset_password_request_model.dart';
import 'package:wqty/authentication/data/models/Login/reset_password_response_model.dart';
import 'package:wqty/authentication/data/models/Register/DataRegisterModel.dart';
import 'package:wqty/authentication/data/models/Register/RegisterRequestModel.dart';
import 'package:wqty/authentication/data/models/Register/error/error_gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/error/error_register_response_model.dart';
import 'package:wqty/authentication/data/models/Register/error/error_verify_code_response_model.dart';
import 'package:wqty/authentication/data/models/Register/gender_request_model.dart';
import 'package:wqty/authentication/data/models/Register/gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/verify_code_request_model.dart';
import 'package:wqty/authentication/data/models/Register/verify_code_response_model.dart';
import 'package:wqty/core/utils/api_constant.dart';

abstract class BaseAuthenticationDataSource {
  Future<Either<ErrorLoginResponseModel, DataLoginModel>>
      loginWithEmailAndPassword(String email, String password);

  Future<Either<ErrorRegisterResponseModel,DataRegisterModel>> register(
      firstName, lastName, email, countryCode, phone, password);

  Future<Either<ErrorGenderResponseModel,GenderResponseModel>> genderMaleOrFemale(String gender);

  Future<Either<ErrorVerifyCodeResponseModel,VerifyCodeResponseModel>> verifyCodeTrueOrFalse(String code);
  Future<Either<ErrorForgetPasswordOrRecentCodeResponseModel,ForgetPasswordOrRecentCodeResponseModel>> forgetPasswordOrRecentCode(String email);
  Future<Either<ErrorResetPasswordResponseModel,ResetPasswordResponseModel>> resetPassword( email, code, password, passwordConfirmation);

}


class AuthenticationDataSource implements BaseAuthenticationDataSource {
  Future<Either<ErrorLoginResponseModel, DataLoginModel>>
      loginWithEmailAndPassword(String email, String password) async {
    final url = KApiConstant.baseUrl + KApiConstant.loginUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode(
        LoginRequestModel(email: email, password: password).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(DataLoginModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(ErrorLoginResponseModel.fromJson(json.decode(Response.body)));
    }
  }

  @override
  Future<Either<ErrorRegisterResponseModel,DataRegisterModel>> register(
      firstName, lastName, email, countryCode, phone, password) async {
    final url = KApiConstant.baseUrl + KApiConstant.registerUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode(
        RegisterRequestModel(
          firstName: firstName,
          lastName: lastName,
          email: email,
          countryCode: countryCode,
          phone: phone,
          password: password,
        ).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(DataRegisterModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(ErrorRegisterResponseModel.fromJson(json.decode(Response.body)));
    }
  }

  @override
  Future<Either<ErrorGenderResponseModel,GenderResponseModel>> genderMaleOrFemale(String gender) async {
    final url = KApiConstant.baseUrl + KApiConstant.genderUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization":"Bearer ${KApiConstant.userToken}",
        // "Authorization":"Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvbG9naW4iLCJpYXQiOjE2NzY2NjQ2MDUsImV4cCI6MTY3OTI1NjYwNSwibmJmIjoxNjc2NjY0NjA1LCJqdGkiOiJhN2JEcVVrVFJQZ2U0NUh6Iiwic3ViIjoiOCIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.41ETCHj13NwhYfa5LcSYUiuVv8KJp2ahD6ja2cpZM3I"
      },
      body: json.encode(
        GenderRequestModel(gender: gender).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(GenderResponseModel.fromJson(json.decode(Response.body)));
    } else {
      return left(ErrorGenderResponseModel.fromJson(json.decode(Response.body)));
    }
  }

  @override
  Future<Either<ErrorVerifyCodeResponseModel,VerifyCodeResponseModel>> verifyCodeTrueOrFalse(String code) async {
    final url = KApiConstant.baseUrl + KApiConstant.verifyCodeUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization":"Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        VerifyCodeRequestModel(verifyCode: code).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(VerifyCodeResponseModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(ErrorVerifyCodeResponseModel.fromJson(json.decode(Response.body)));
    }
  }
  Future<Either<ErrorForgetPasswordOrRecentCodeResponseModel,ForgetPasswordOrRecentCodeResponseModel>> forgetPasswordOrRecentCode(String email)async{
    final url = KApiConstant.baseUrl + KApiConstant.forgetPasswordUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
      },
      body: json.encode(
        ForgetPasswordOrRecentCodeRequestModel(email: email).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(ForgetPasswordOrRecentCodeResponseModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(ErrorForgetPasswordOrRecentCodeResponseModel.fromJson(json.decode(Response.body)));
    }
  }

  @override
  Future<Either<ErrorResetPasswordResponseModel, ResetPasswordResponseModel>> resetPassword(email, code, password, passwordConfirmation)async {
    final url = KApiConstant.baseUrl +KApiConstant.resetPasswordUrl ;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
      },
      body: json.encode(
        ResetPasswordRequestModel(email: email,code: code,password: password,passwordConfirmation: passwordConfirmation).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(ResetPasswordResponseModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(ErrorResetPasswordResponseModel.fromJson(json.decode(Response.body)));
    }
  }

}
