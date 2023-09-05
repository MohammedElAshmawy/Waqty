import 'package:dartz/dartz.dart';
import 'package:wqty/features/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/features/authentication/data/models/login_models/login_model.dart';
import 'package:wqty/features/authentication/data/models/register_models/data_register_model.dart';
import 'package:wqty/features/authentication/data/models/gender_model/gender_response_model.dart';
import 'package:wqty/features/authentication/data/models/forget_password_models/forget_password_or_recent_code_response_model.dart';
import 'package:wqty/features/authentication/data/models/reset_password_models/reset_password_response_model.dart';
import 'package:wqty/features/authentication/data/models/verify_code_model/verify_code_response_model.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';

class AuthenticationRepository extends BaseAuthenticationRepository {
 final BaseAuthenticationDataSource baseAuthenticationDataSource;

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
      return await baseAuthenticationDataSource
          .genderMaleOrFemale(genderParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, VerifyCodeResponseModel>> verifyCodeTrueOrFalse(
      VerifyCodeParameter verifyCodeParameter) async {
    try {
      return await baseAuthenticationDataSource
          .verifyCodeTrueOrFalse(verifyCodeParameter);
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
  Future<Either<Failure, ResetPasswordResponseModel>> resetPassword(
      ResetParameter resetParameter) async {
    try {
      return await baseAuthenticationDataSource.resetPassword(resetParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
