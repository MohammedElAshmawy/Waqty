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
import 'package:wqty/authentication/domain/entities/login/Login.dart';
import 'package:wqty/authentication/domain/entities/login/Login_send_data.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_Login_response.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_forget_password_or_resent_code.dart';
import 'package:wqty/authentication/domain/entities/login/error/error_resetet_password_response.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_request.dart';
import 'package:wqty/authentication/domain/entities/login/forget_password_or_recent_code_response.dart';
import 'package:wqty/authentication/domain/entities/login/reset_password_request.dart';
import 'package:wqty/authentication/domain/entities/login/resetet_password_response.dart';
import 'package:wqty/authentication/domain/use_cases/Login_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/exceptions/failure.dart';

abstract class BaseAuthenticationRepository{

  Future<Either<Failure,Login>> loginWithEmailAndPassword(LoginParameter loginParameter);
  Future<Either<ErrorRegisterResponse,DataRegister>> register(RegisterParameter registerParameter);
  Future<Either<ErrorGenderResponse,GenderResponse>> genderMaleOrFemale(GenderParameter genderParameter);
  Future<Either<ErrorVerifyCodeResponse,VerifyCodeResponse>> verifyCodeTrueOrFalse(VerifyCodeParameter verifyCodeParameter);
  Future<Either<ErrorForgetPasswordOrRecentCodeResponse,ForgetPasswordOrRecentCodeResponse>> forgetPasswordOrRecentCode(ForgetPasswordParameter forgetPasswordParameter);
  Future<Either<ErrorResetPasswordResponse,ResetPasswordResponse>> resetPassword(ResetParameter resetParameter);


}