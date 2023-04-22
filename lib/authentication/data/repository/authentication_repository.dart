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
import 'package:wqty/authentication/domain/use_cases/Login_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/verify_code_use_case.dart';

class AuthenticationRepository extends BaseAuthenticationRepository {
  BaseAuthenticationDataSource baseAuthenticationDataSource;

  AuthenticationRepository(this.baseAuthenticationDataSource);

  @override
  Future<Either<ErrorLoginResponseModel, DataLoginModel>>
  loginWithEmailAndPassword(LoginParameter loginParameter) async {
    return await baseAuthenticationDataSource.loginWithEmailAndPassword(loginParameter);
  }

  @override
  Future<Either<ErrorRegisterResponseModel, DataRegisterModel>> register(
      RegisterParameter registerParameter) async {
    return await baseAuthenticationDataSource.register(registerParameter);
  }

  @override
  Future<Either<ErrorGenderResponseModel, GenderResponseModel>>
  genderMaleOrFemale(GenderParameter genderParameter) async {
    return await baseAuthenticationDataSource.genderMaleOrFemale(genderParameter);
  }

  @override
  Future<Either<ErrorVerifyCodeResponseModel, VerifyCodeResponseModel>>
  verifyCodeTrueOrFalse(VerifyCodeParameter verifyCodeParameter) async {
    return await baseAuthenticationDataSource.verifyCodeTrueOrFalse(
        verifyCodeParameter);
  }

  @override
  Future<
      Either<ErrorForgetPasswordOrRecentCodeResponseModel,
          ForgetPasswordOrRecentCodeResponseModel>> forgetPasswordOrRecentCode(
      ForgetPasswordParameter forgetPasswordParameter) async {
    return await baseAuthenticationDataSource.forgetPasswordOrRecentCode(forgetPasswordParameter);
  }

  @override
  Future<Either<ErrorResetPasswordResponseModel,
      ResetPasswordResponseModel>> resetPassword(
      ResetParameter resetParameter) async {
    return await baseAuthenticationDataSource.resetPassword(resetParameter);
  }
}
