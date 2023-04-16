import 'package:dartz/dartz.dart';

import 'package:wqty/authentication/domain/entities/Register/DataRegister.dart';
import 'package:wqty/authentication/domain/entities/Register/RegisterRequest.dart';
import 'package:wqty/authentication/domain/entities/Register/Verify_Code_Request.dart';
import 'package:wqty/authentication/domain/entities/Register/Verify_Code_Response.dart';
import 'package:wqty/authentication/domain/entities/Register/errors/error_gender_response.dart';
import 'package:wqty/authentication/domain/entities/Register/errors/error_register_response.dart';
import 'package:wqty/authentication/domain/entities/Register/errors/error_verify_code_response.dart';
import 'package:wqty/authentication/domain/entities/Register/gender_Request.dart';
import 'package:wqty/authentication/domain/entities/Register/gender_Response.dart';
import 'package:wqty/authentication/domain/entities/login/DataLogin.dart';
import 'package:wqty/authentication/domain/entities/login/LoginRequest.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_Login_response.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_forget_password_or_resent_code.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_resetet_password_response.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_request.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_response.dart';
import 'package:wqty/authentication/domain/entities/login/reset_password_request.dart';
import 'package:wqty/authentication/domain/entities/login/resetet_password_response.dart';

abstract class BaseAuthenticationRepository{

  Future<Either<ErrorLoginResponse,DataLogin>> loginWithEmailAndPassword(LoginRequest loginRequest);
  Future<Either<ErrorRegisterResponse,DataRegister>> register(RegisterRequest register);
  Future<Either<ErrorGenderResponse,GenderResponse>> genderMaleOrFemale(GenderRequest gender);
  Future<Either<ErrorVerifyCodeResponse,VerifyCodeResponse>> verifyCodeTrueOrFalse(VerifyCodeRequest code);
  Future<Either<ErrorForgetPasswordOrRecentCodeResponse,ForgetPasswordOrRecentCodeResponse>> forgetPasswordOrRecentCode(ForgetPasswordOrRecentCodeRequest email);
  Future<Either<ErrorResetPasswordResponse,ResetPasswordResponse>> resetPassword(ResetPasswordRequest resetPasswordRequest);


}