import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/core/api/status_code.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/code_error.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/email_error.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/message_error.dart';
import 'package:wqty/core/utils/app_strings.dart';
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
  ApiConsumer apiConsumer;

  AuthenticationDataSource({required this.apiConsumer});

  @override
  Future<Either<Failure, LoginModel>> loginWithEmailAndPassword(
      LoginParameter loginParameter) async {
    final response = await apiConsumer.post(
        EndPoints.loginUrl,
        LoginSendDataModel(
                email: loginParameter.email, password: loginParameter.password)
            .toJson(),
        null);
    if (response.statusCode == StatusCode.ok) {
      return Right(LoginModel.fromJson(jsonDecode(response.body)));
    } else if (response.statusCode == StatusCode.badRequest) {
      return Left(MessageError.fromJson(jsonDecode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(jsonDecode(response.body)));
    }
  }

  @override
  Future<Either<Failure, DataRegisterModel>> register(
      RegisterParameter registerParameter) async {
    final response = await apiConsumer.post(
        EndPoints.registerUrl,
        RegisterRequestModel(
          firstName: registerParameter.firstName,
          lastName: registerParameter.lastName,
          email: registerParameter.email,
          countryCode: registerParameter.countryCode,
          phone: registerParameter.phone,
          password: registerParameter.password,
        ).toJson(),
        null);

    if (response.statusCode == StatusCode.ok) {
      return Right(DataRegisterModel.fromJson(jsonDecode(response.body)));
    } else if (response.statusCode == StatusCode.badRequest) {
      return Left(EmailError.fromJson(jsonDecode(response.body)));
    } else {
      throw ServerException(
        serverFailure: ServerFailure.fromJson(jsonDecode(response.body)),
      );
    }
  }

  @override
  Future<Either<Failure, GenderResponseModel>> genderMaleOrFemale(
      GenderParameter genderParameter) async {
    final response = await apiConsumer.post(EndPoints.genderUrl,
        GenderRequestModel(gender: genderParameter.gender).toJson(), {
      ///
      AppStrings.appAuthorization:
          "${AppStrings.appBearer} ${KApiConstant.userToken}",
    });
    if (response.statusCode == StatusCode.ok) {
      return Right(GenderResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == StatusCode.unauthorized) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, VerifyCodeResponseModel>> verifyCodeTrueOrFalse(
      VerifyCodeParameter verifyCodeParameter) async {
    final response = await apiConsumer.post(EndPoints.verifyCodeUrl,
        VerifyCodeRequestModel(verifyCode: verifyCodeParameter.code).toJson(), {
      ///
      AppStrings.appAuthorization:
          "${AppStrings.appBearer} ${KApiConstant.userToken}",
    });
    if (response.statusCode == StatusCode.ok) {
      return Right(
          VerifyCodeResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == StatusCode.badRequest ||
        response.statusCode == StatusCode.unauthorized) {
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
    final response = await apiConsumer.post(
        EndPoints.forgetPasswordUrl,
        ForgetPasswordOrRecentCodeRequestModel(
                email: forgetPasswordParameter.email)
            .toJson(),
        null);
    if (response.statusCode == StatusCode.ok) {
      return Right(
        ForgetPasswordOrRecentCodeResponseModel.fromJson(
            json.decode(response.body)),
      );
    } else if (response.statusCode == StatusCode.badRequest) {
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
    final response = await apiConsumer.post(
        EndPoints.forgetPasswordUrl,
        ResetPasswordRequestModel(
                email: resetParameter.email,
                code: resetParameter.code,
                password: resetParameter.password,
                passwordConfirmation: resetParameter.passwordConfirmation)
            .toJson(),
        null);
    if (response.statusCode == StatusCode.ok) {
      return Right(
          ResetPasswordResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == StatusCode.badRequest) {
      return Left(CodeError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
}
