import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:wqty/features/authentication/data/models/login_models/login_model.dart';
import 'package:wqty/features/authentication/data/models/login_models/login_send_data_model.dart';
import 'package:wqty/features/authentication/data/models/forget_password_models/forget_password_or_recent_code_request_model.dart';
import 'package:wqty/features/authentication/data/models/reset_password_models/reset_password_request_model.dart';
import 'package:wqty/features/authentication/data/models/register_models/data_register_model.dart';
import 'package:wqty/features/authentication/data/models/register_models/register_request_model.dart';
import 'package:wqty/features/authentication/data/models/gender_model/gender_request_model.dart';
import 'package:wqty/features/authentication/data/models/gender_model/gender_response_model.dart';
import 'package:wqty/features/authentication/data/models/verify_code_model/verify_code_request_model.dart';
import 'package:wqty/features/authentication/data/models/verify_code_model/verify_code_response_model.dart';
import 'package:wqty/features/authentication/data/models/forget_password_models/forget_password_or_recent_code_response_model.dart';
import 'package:wqty/features/authentication/data/models/reset_password_models/reset_password_response_model.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/errors/code_error.dart';
import 'package:wqty/core/network/errors/message_error.dart';
import 'package:wqty/core/network/errors/email_error.dart';
import 'package:wqty/core/utils/api_constant.dart';

abstract class BaseAuthenticationDataSource {
  Future<Either<Failure, LoginModel>> loginWithEmailAndPassword(
      LoginParameter loginParameter);

  Future<Either<Failure, DataRegisterModel>> register(
      RegisterParameter registerParameter);

  Future<Either<Failure, GenderResponseModel>> genderMaleOrFemale(
      GenderParameter genderParameter);

  Future<Either<Failure, VerifyCodeResponseModel>> verifyCodeTrueOrFalse(
      VerifyCodeParameter verifyCodeParameter);

  Future<Either<Failure, ForgetPasswordOrRecentCodeResponseModel>>
      forgetPasswordOrRecentCode(
          ForgetPasswordParameter forgetPasswordParameter);

  Future<Either<Failure, ResetPasswordResponseModel>> resetPassword(
      ResetParameter resetParameter);
}

class AuthenticationDataSource implements BaseAuthenticationDataSource {
  @override
  Future<Either<Failure, LoginModel>> loginWithEmailAndPassword(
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
      return Right(LoginModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, DataRegisterModel>> register(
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
      return Right(DataRegisterModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(EmailError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
        serverFailure: ServerFailure.fromJson(json.decode(response.body)),
      );
    }
  }

  @override
  Future<Either<Failure, GenderResponseModel>> genderMaleOrFemale(
      GenderParameter genderParameter) async {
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
      return Right(GenderResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, VerifyCodeResponseModel>> verifyCodeTrueOrFalse(
      VerifyCodeParameter verifyCodeParameter) async {
    final url = KApiConstant.verifyCodeUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        VerifyCodeRequestModel(verifyCode: verifyCodeParameter.code).toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return Right(
          VerifyCodeResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, ForgetPasswordOrRecentCodeResponseModel>>
      forgetPasswordOrRecentCode(
          ForgetPasswordParameter forgetPasswordParameter) async {
    final url = KApiConstant.forgetPasswordUrl();
    final response = await http.post(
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
    if (response.statusCode == 200) {
      return Right(
        ForgetPasswordOrRecentCodeResponseModel.fromJson(
            json.decode(response.body)),
      );
    } else if (response.statusCode == 400) {
      return Left(
        EmailError.fromJson(json.decode(response.body)),
      );
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, ResetPasswordResponseModel>> resetPassword(
      ResetParameter resetParameter) async {
    final url = KApiConstant.resetPasswordUrl();
    final response = await http.post(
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
    if (response.statusCode == 200) {
      return Right(
          ResetPasswordResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(CodeError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
}
