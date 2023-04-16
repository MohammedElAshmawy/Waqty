import 'package:dartz/dartz.dart';
import 'package:wqty/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/authentication/data/models/Login/DataLoginModel.dart';
import 'package:wqty/authentication/data/models/Login/error/error_Login_response_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_forget_password_or_resent_code_model.dart';
import 'package:wqty/authentication/data/models/Login/error/error_reset_password_model.dart';
import 'package:wqty/authentication/data/models/Login/forget_password_or_recent_code_response_model.dart';
import 'package:wqty/authentication/data/models/Login/reset_password_response_model.dart';
import 'package:wqty/authentication/data/models/Register/DataRegisterModel.dart';
import 'package:wqty/authentication/data/models/Register/error/error_gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/error/error_register_response_model.dart';
import 'package:wqty/authentication/data/models/Register/error/error_verify_code_response_model.dart';
import 'package:wqty/authentication/data/models/Register/gender_response_model.dart';
import 'package:wqty/authentication/data/models/Register/verify_code_response_model.dart';
import 'package:wqty/authentication/domain/entities/Register/RegisterRequest.dart';
import 'package:wqty/authentication/domain/entities/Register/Verify_Code_Request.dart';
import 'package:wqty/authentication/domain/entities/Register/gender_Request.dart';
import 'package:wqty/authentication/domain/entities/login/LoginRequest.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_resetet_password_response.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_request.dart';
import 'package:wqty/authentication/domain/entities/login/reset_password_request.dart';
import 'package:wqty/authentication/domain/entities/login/resetet_password_response.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';

class AuthenticationRepository extends BaseAuthenticationRepository {
  BaseAuthenticationDataSource baseAuthenticationDataSource;

  AuthenticationRepository(this.baseAuthenticationDataSource);

  @override
  Future<Either<ErrorLoginResponseModel, DataLoginModel>>
  loginWithEmailAndPassword(LoginRequest loginRequest) async {
    return await baseAuthenticationDataSource.loginWithEmailAndPassword(
        loginRequest.email, loginRequest.password);
  }

  @override
  Future<Either<ErrorRegisterResponseModel, DataRegisterModel>> register(
      RegisterRequest register) async {
    return await baseAuthenticationDataSource.register(
      register.firstName,
      register.lastName,
      register.email,
      register.countryCode,
      register.phone,
      register.password,
    );
  }

  @override
  Future<Either<ErrorGenderResponseModel, GenderResponseModel>>
  genderMaleOrFemale(GenderRequest gender) async {
    return await baseAuthenticationDataSource.genderMaleOrFemale(gender.gender);
  }

  @override
  Future<Either<ErrorVerifyCodeResponseModel, VerifyCodeResponseModel>>
  verifyCodeTrueOrFalse(VerifyCodeRequest code) async {
    return await baseAuthenticationDataSource.verifyCodeTrueOrFalse(
        code.verifyCode);
  }

  @override
  Future<
      Either<ErrorForgetPasswordOrRecentCodeResponseModel,
          ForgetPasswordOrRecentCodeResponseModel>> forgetPasswordOrRecentCode(
      ForgetPasswordOrRecentCodeRequest email) async {
    return await baseAuthenticationDataSource.forgetPasswordOrRecentCode(
        email.email);
  }

  @override
  Future<Either<ErrorResetPasswordResponseModel,
      ResetPasswordResponseModel>> resetPassword(
      ResetPasswordRequest resetPasswordRequest) async {
    return await baseAuthenticationDataSource.resetPassword(
        resetPasswordRequest.email, resetPasswordRequest.code,
        resetPasswordRequest.password,
        resetPasswordRequest.passwordConfirmation);
  }
}
