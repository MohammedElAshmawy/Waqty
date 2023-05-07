import 'package:dartz/dartz.dart';
import 'package:wqty/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/authentication/data/models/Login/Login_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_forget_password_or_resent_code_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_reset_password_model.dart';
import 'package:wqty/authentication/data/models/Register/DataRegisterModel.dart';
import 'package:wqty/authentication/data/models/Register/gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/verify_code_response_model.dart';
import 'package:wqty/authentication/data/models/forget_password_models/forget_password_or_recent_code_response_model.dart';
import 'package:wqty/authentication/data/models/reset_password_models/reset_password_response_model.dart';
import 'package:wqty/authentication/domain/entities/login/Login.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/authentication/domain/use_cases/Login_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';


class AuthenticationRepository extends BaseAuthenticationRepository {
  BaseAuthenticationDataSource baseAuthenticationDataSource;

  AuthenticationRepository(this.baseAuthenticationDataSource);

  @override
  Future<Either<Failure, LoginModel>> loginWithEmailAndPassword(
      LoginParameter loginParameter) async {
    try {
      return await baseAuthenticationDataSource
          .loginWithEmailAndPassword(loginParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, DataRegisterModel>> register(
      RegisterParameter registerParameter) async {
    try {
      return await baseAuthenticationDataSource.register(registerParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, GenderResponseModel>> genderMaleOrFemale(
      GenderParameter genderParameter) async {
    try {
      return Right(await baseAuthenticationDataSource
          .genderMaleOrFemale(genderParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, VerifyCodeResponseModel>>
  verifyCodeTrueOrFalse(VerifyCodeParameter verifyCodeParameter) async {
    try {
      return Right(await baseAuthenticationDataSource.verifyCodeTrueOrFalse(
          verifyCodeParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ForgetPasswordOrRecentCodeResponseModel>>
      forgetPasswordOrRecentCode(
          ForgetPasswordParameter forgetPasswordParameter) async {
    try {
      return await baseAuthenticationDataSource
          .forgetPasswordOrRecentCode(forgetPasswordParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure,
      ResetPasswordResponseModel>> resetPassword(
      ResetParameter resetParameter) async {
    return await baseAuthenticationDataSource.resetPassword(resetParameter);
  }
}
