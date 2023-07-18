part of 'authentication_cubit.dart';

abstract class AuthenticationState extends Equatable {
  const AuthenticationState();

  @override
  List<Object> get props => [];
}

class OnBoardingInitialState extends AuthenticationState {}

class OnPageChangedState extends AuthenticationState {
  final int currentPage;

  const OnPageChangedState(this.currentPage);
}

class OnObscureTextChangedSignInState extends AuthenticationState {
  final bool obscureTextSignIn;

  const OnObscureTextChangedSignInState(this.obscureTextSignIn);
}

class OnObscureTextChangedRegisterState extends AuthenticationState {
  final bool obscureTextRegister;

  const OnObscureTextChangedRegisterState(this.obscureTextRegister);
}

class OnObscureTextChangedResetPasswordState extends AuthenticationState {
  final bool obscureTextResetPassword;

  const OnObscureTextChangedResetPasswordState(this.obscureTextResetPassword);
}

class OnObscureTextChangedConfirmResetPasswordState
    extends AuthenticationState {
  final bool obscureTextConfirmResetPassword;

  const OnObscureTextChangedConfirmResetPasswordState(
      this.obscureTextConfirmResetPassword);
}

class OnLoadingLoginState extends AuthenticationState {}

class OnLoginSuccessState extends AuthenticationState {
  final PersonData data;

  const OnLoginSuccessState(this.data);
}

class OnLoginErrorState extends AuthenticationState {
  final String errorMessage;

  const OnLoginErrorState(this.errorMessage);
}

class OnLoginCatchErrorState extends AuthenticationState {}


class OnLoadingRegisterState extends AuthenticationState {}

class OnRegisterSuccessState extends AuthenticationState {
  final DataRegister data;

  const OnRegisterSuccessState(this.data);
}

class OnRegisterErrorState extends AuthenticationState {
  final String errorMessage;

  const OnRegisterErrorState(this.errorMessage);
}

class OnRegisterCatchErrorState extends AuthenticationState {}


class OnLoadingGenderState extends AuthenticationState {}

class OnGenderSuccessState extends AuthenticationState {}

class OnGenderErrorState extends AuthenticationState {
  final String errorMessage;

  const OnGenderErrorState(this.errorMessage);
}

class OnGenderCatchErrorState extends AuthenticationState {}

class OnSetGenderZeroOrOneState extends AuthenticationState {}

class OnLoadingVerifyCodeState extends AuthenticationState {}

class OnVerifyCodeSuccessState extends AuthenticationState {
  final String? code;

  const OnVerifyCodeSuccessState({this.code});
}

class OnVerifyCodeErrorState extends AuthenticationState {
  final String errorMessage;

  OnVerifyCodeErrorState(this.errorMessage);
}

class OnVerifyCodeCatchErrorState extends AuthenticationState {}

class OnVerifyCodeTimerState extends AuthenticationState {}

class OnLoadingForgetPasswordState extends AuthenticationState {}

class OnForgetPasswordSuccessState extends AuthenticationState {
  ForgetPasswordOrRecentCodeResponseData forgetPasswordData;

  OnForgetPasswordSuccessState(this.forgetPasswordData);
}

class OnForgetPasswordErrorState extends AuthenticationState {
  final String errorMessage;

  OnForgetPasswordErrorState(this.errorMessage);
}

class OnForgetPasswordCatchErrorState extends AuthenticationState {}


class OnLoadingResendPasswordState extends AuthenticationState {}

class OnResendPasswordSuccessState extends AuthenticationState {
  ForgetPasswordOrRecentCodeResponseData forgetPasswordData;

  OnResendPasswordSuccessState(this.forgetPasswordData);
}

class OnResendPasswordErrorState extends AuthenticationState {
  final String errorMessage;

  OnResendPasswordErrorState(this.errorMessage);
}

class OnResentPasswordCatchErrorState extends AuthenticationState {}


class OnLoadingResetPasswordState extends AuthenticationState {}

class OnResetPasswordSuccessState extends AuthenticationState {}

class OnResetPasswordErrorState extends AuthenticationState {
  final String errorMessage;

  OnResetPasswordErrorState(this.errorMessage);
}

class OnResetPasswordCatchErrorState extends AuthenticationState {}





