import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/authentication/data/models/Login/Login_model.dart';
import 'package:wqty/authentication/data/models/Login/Login_send_data_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_forget_password_or_resent_code_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_reset_password_model.dart';
import 'package:wqty/authentication/data/models/Login/forget_password_or_recent_code_request_model.dart';
import 'package:wqty/authentication/data/models/Login/forget_password_or_recent_code_response_model.dart';
import 'package:wqty/authentication/data/models/Login/reset_password_request_model.dart';
import 'package:wqty/authentication/data/models/Login/reset_password_response_model.dart';
import 'package:wqty/authentication/data/models/Register/DataRegisterModel.dart';
import 'package:wqty/authentication/data/models/Register/RegisterRequestModel.dart';
import 'package:wqty/authentication/data/models/Register/error/error_gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/error/error_verify_code_response_model.dart';
import 'package:wqty/authentication/data/models/Register/gender_request_model.dart';
import 'package:wqty/authentication/data/models/Register/gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/verify_code_request_model.dart';
import 'package:wqty/authentication/data/models/Register/verify_code_response_model.dart';
import 'package:wqty/authentication/domain/use_cases/Login_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/network/errors/error_message_model.dart';
import 'package:wqty/core/utils/api_constant.dart';

abstract class BaseAuthenticationDataSource {
  Future<LoginModel> loginWithEmailAndPassword(LoginParameter loginParameter);

  Future<DataRegisterModel> register(RegisterParameter registerParameter);

  Future< GenderResponseModel> genderMaleOrFemale(GenderParameter genderParameter);

  Future<Either<ErrorVerifyCodeResponseModel, VerifyCodeResponseModel>>
      verifyCodeTrueOrFalse(VerifyCodeParameter verifyCodeParameter);

  Future<
      Either<ErrorForgetPasswordOrRecentCodeResponseModel,
          ForgetPasswordOrRecentCodeResponseModel>> forgetPasswordOrRecentCode(
      ForgetPasswordParameter forgetPasswordParameter);

  Future<Either<ErrorResetPasswordResponseModel, ResetPasswordResponseModel>>
      resetPassword(ResetParameter resetParameter);
}

class AuthenticationDataSource implements BaseAuthenticationDataSource {
  @override
  Future<LoginModel> loginWithEmailAndPassword(
      LoginParameter loginParameter) async {
    final url = KApiConstant.loginUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode(
        LoginSendDataModel(
                email: loginParameter.email, password: loginParameter.password)
            .toJson(),
      ),
    );
    if (response.statusCode == 200) {
      print("done");
      return LoginModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          errorMessageModel:
              ErrorMessageModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<DataRegisterModel> register(
      RegisterParameter registerParameter) async {
    final url = KApiConstant.registerUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode(
        RegisterRequestModel(
          firstName: registerParameter.firstName,
          lastName: registerParameter.lastName,
          email: registerParameter.email,
          countryCode: registerParameter.countryCode,
          phone: registerParameter.phone,
          password: registerParameter.password,
        ).toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return DataRegisterModel.fromJson(json.decode(response.body));
    } else {
      print(ErrorMessageModel.fromJson(json.decode(response.body)));
      throw ServerException(
          errorMessageModel:
              ErrorMessageModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future< GenderResponseModel> genderMaleOrFemale(GenderParameter genderParameter) async {
    final url = KApiConstant.genderUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        GenderRequestModel(gender: genderParameter.gender).toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return GenderResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          errorMessageModel:
          ErrorMessageModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorVerifyCodeResponseModel, VerifyCodeResponseModel>>
      verifyCodeTrueOrFalse(VerifyCodeParameter verifyCodeParameter) async {
    final url = KApiConstant.baseUrl + KApiConstant.verifyCodeUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        VerifyCodeRequestModel(verifyCode: verifyCodeParameter.code).toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(
          VerifyCodeResponseModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(
          ErrorVerifyCodeResponseModel.fromJson(json.decode(Response.body)));
    }
  }

  Future<
      Either<ErrorForgetPasswordOrRecentCodeResponseModel,
          ForgetPasswordOrRecentCodeResponseModel>> forgetPasswordOrRecentCode(
      ForgetPasswordParameter forgetPasswordParameter) async {
    final url = KApiConstant.baseUrl + KApiConstant.forgetPasswordUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
      },
      body: json.encode(
        ForgetPasswordOrRecentCodeRequestModel(
                email: forgetPasswordParameter.email)
            .toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(ForgetPasswordOrRecentCodeResponseModel.fromJson(
          json.decode(Response.body)));
    } else {
      return Left(ErrorForgetPasswordOrRecentCodeResponseModel.fromJson(
          json.decode(Response.body)));
    }
  }

  @override
  Future<Either<ErrorResetPasswordResponseModel, ResetPasswordResponseModel>>
      resetPassword(ResetParameter resetParameter) async {
    final url = KApiConstant.baseUrl + KApiConstant.resetPasswordUrl;
    final Response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
      },
      body: json.encode(
        ResetPasswordRequestModel(
                email: resetParameter.email,
                code: resetParameter.code,
                password: resetParameter.password,
                passwordConfirmation: resetParameter.passwordConfirmation)
            .toJson(),
      ),
    );
    if (Response.statusCode == 200) {
      return Right(
          ResetPasswordResponseModel.fromJson(json.decode(Response.body)));
    } else {
      return Left(
          ErrorResetPasswordResponseModel.fromJson(json.decode(Response.body)));
    }
  }
}
