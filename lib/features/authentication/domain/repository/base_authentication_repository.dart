import 'package:dartz/dartz.dart';
import 'package:wqty/features/authentication/domain/entities/Register/data_register.dart';
import 'package:wqty/features/authentication/domain/entities/verify_code/verify_code_response.dart';
import 'package:wqty/features/authentication/domain/entities/gender/gender_response.dart';
import 'package:wqty/features/authentication/domain/entities/login/login.dart';
import 'package:wqty/features/authentication/domain/entities/forget_password/forget_password_or_recent_code_response.dart';
import 'package:wqty/features/authentication/domain/entities/reset_password/resetet_password_response.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/exceptions/failure.dart';

abstract class BaseAuthenticationRepository{

  Future<Either<Failure,Login>> loginWithEmailAndPassword(LoginParameter loginParameter);
  Future<Either<Failure,DataRegister>> register(RegisterParameter registerParameter);
  Future<Either<Failure,GenderResponse>> genderMaleOrFemale(GenderParameter genderParameter);
  Future<Either<Failure,VerifyCodeResponse>> verifyCodeTrueOrFalse(VerifyCodeParameter verifyCodeParameter);
  Future<Either<Failure,ForgetPasswordOrRecentCodeResponse>> forgetPasswordOrRecentCode(ForgetPasswordParameter forgetPasswordParameter);
  Future<Either<Failure,ResetPasswordResponse>> resetPassword(ResetParameter resetParameter);


}