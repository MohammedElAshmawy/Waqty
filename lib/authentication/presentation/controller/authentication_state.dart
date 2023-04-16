part of 'authentication_cubit.dart';

abstract class AuthenticationState {}

class OnBoardingInitialState extends AuthenticationState {}

class OnPageChangedState extends AuthenticationState {
  final int currentPage;
  OnPageChangedState(this.currentPage);
}
class OnObscureTextChangedSignInState extends AuthenticationState {
  final bool obscureTextSignIn;

  OnObscureTextChangedSignInState(this.obscureTextSignIn);
}
class OnObscureTextChangedRegisterState extends AuthenticationState {
  final bool obscureTextRegister;

  OnObscureTextChangedRegisterState(this.obscureTextRegister);
}
class OnObscureTextChangedResetPasswordState extends AuthenticationState {
  final bool obscureTextResetPassword;

  OnObscureTextChangedResetPasswordState(this.obscureTextResetPassword);
}

class OnObscureTextChangedConfirmResetPasswordState extends AuthenticationState {
  final bool obscureTextConfirmResetPassword;

  OnObscureTextChangedConfirmResetPasswordState(this.obscureTextConfirmResetPassword);
}

class changeState extends AuthenticationState {}


class OnCatchErrorState extends AuthenticationState{}

class OnLoadingLoginState extends AuthenticationState{}
class OnLoginSuccessState extends AuthenticationState{
  final LoginResponse data;

  OnLoginSuccessState(this.data);
}
class OnLoginErrorState extends AuthenticationState{
  final String errorMessage;

  OnLoginErrorState(this.errorMessage);
}
class OnLoadingRegisterState extends AuthenticationState{}
class OnRegisterSuccessState extends AuthenticationState{
  final DataRegister data;

  OnRegisterSuccessState(this.data);
}
class OnRegisterErrorState extends AuthenticationState{
  final String errorMessage;

  OnRegisterErrorState(this.errorMessage);
}
class OnLoadingGenderState extends AuthenticationState{}
class OnGenderSuccessState extends AuthenticationState{}
class OnGenderErrorState extends AuthenticationState{
  final String errorMessage;

  OnGenderErrorState(this.errorMessage);
}
class OnSetGenderZeroOrOneState extends AuthenticationState{}

class OnLoadingVerifyCodeState extends AuthenticationState{}
class OnVerifyCodeSuccessState extends AuthenticationState{
  final String? code;

  OnVerifyCodeSuccessState({this.code});
}
class OnVerifyCodeErrorState extends AuthenticationState{
  final String errorMessage;

  OnVerifyCodeErrorState(this.errorMessage);
}
class OnVerifyCodeTimerState extends AuthenticationState{}


class OnLoadingForgetPasswordState extends AuthenticationState{}
class OnForgetPasswordSuccessState extends AuthenticationState{
  final String name;
  final String email;
  final int code;


  OnForgetPasswordSuccessState(this.name, this.email,this.code);
}
class OnForgetPasswordErrorState extends AuthenticationState{
  final String errorMessage;

  OnForgetPasswordErrorState(this.errorMessage);
}

class OnLoadingResetPasswordState extends AuthenticationState{}
class OnResetPasswordSuccessState extends AuthenticationState{}
class OnResetPasswordErrorState extends AuthenticationState{
  final String errorMessage;

  OnResetPasswordErrorState(this.errorMessage);
}





