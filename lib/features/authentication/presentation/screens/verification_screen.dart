import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/features/authentication/presentation/Widgets/app_bar_authentication.dart';
import 'package:wqty/features/authentication/presentation/Widgets/button.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/features/authentication/presentation/screens/reset_password_screen.dart';
import 'package:wqty/core/errors_and_success_response/errors_screen/error_screen.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/features/home/presentation/screens/bottom_navigation_screen.dart';
import 'package:wqty/core/widgets/text_field.dart';

class VerificationScreen extends StatelessWidget {
  final bool register;
  final String name;
  final String email;

   const  VerificationScreen(
      {required this.register,
      required this.name,
      required this.email,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData=MediaQuery.of(context);
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.0.w),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: queryData.size.height*.05),
                  title(context),
                  SizedBox(height: queryData.size.height*.017),
                  text(context, AppStrings.verificationTextHey + name),
                  SizedBox(height: queryData.size.height*.009),
                  text(context, AppStrings.verificationTextVerify),
                  SizedBox(height: queryData.size.height*.009),
                  subText(
                      context,
                      "${AppStrings.verificationSubTextVerification}${email.substring(0, (email.indexOf("@") / 2).floor())}***"
                          "${email.substring(email.indexOf("@") + ((email.length - email.indexOf("@")) / 2).floor())}",
                      false),
                  SizedBox(height: queryData.size.height*.06),

                  verifyCodeTextField(context, register),
                  SizedBox(height:queryData.size.height*.044 ),
                  if (!register)
                    BlocConsumer<AuthenticationCubit, AuthenticationState>(
                      buildWhen: (previous, current) {
                        return current is OnVerifyCodeTimerState;
                      },
                      listener: (context, state) {},
                      builder: (context, state) {
                        return Center(
                          child: AuthenticationCubit.get(context)
                              .timer!
                              .isActive
                              ? subText(
                              context,
                              "${AppStrings.verificationResendIn} ${AuthenticationCubit.get(context).minutes.toString().padLeft(2, '0')}:"
                                  "${AuthenticationCubit.get(context).second.toString().padLeft(2, '0')}",
                              false)
                              : TextButton(
                            child: subText(
                                context,
                                AppStrings.verificationResendIn
                                    .split(" ")[0],
                                true),
                            onPressed: () {
                              AuthenticationCubit.get(context)
                                  .startTimer();
                              AuthenticationCubit.get(context)
                                  .resendPassword();
                            },
                          ),
                        );
                      },
                    ),
                  SizedBox(height:queryData.size.height*.4),
                ],
              ),
              buttonConfirm(context, register),
            ],
          ),
        ),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      AppStrings.verificationTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  Text text(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  Text subText(BuildContext context, String txt,bool resend) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        color: resend?KColors.greenColor:KColors.greyColorWithNotOpacityThink,
        fontSize: 14.sp,
      ),
    );
  }

  Widget verifyCodeTextField(BuildContext context, bool register) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        SizedBox(
            width: 55.r,
            child: verificationCode1(register, context)),
        SizedBox(width: MediaQuery.of(context).size.width*.033),
        SizedBox(
            width: 55.r,
            child: verificationCode2(register, context)),
        SizedBox(width: MediaQuery.of(context).size.width*.033),
        SizedBox(
            width: 55.r,
            child: verificationCode3(register, context)),
        SizedBox(width: MediaQuery.of(context).size.width*.033),
        SizedBox(
            width: 55.r,
            child: verificationCode4(register, context)),
        const Spacer(),
      ],
    );
  }

  Widget verificationCode4(bool register, BuildContext context) {
    return TextFieldWidget(
      controller: register
          ? AuthenticationCubit.get(context)
          .editingControllerValidationRegister4
          : AuthenticationCubit.get(context)
          .editingControllerCodeValidationResetPassword4,
      formKey: register
          ? AuthenticationCubit.get(context).globalKeyValidationRegister4
          : AuthenticationCubit.get(context)
          .globalKeyValidationResetPassword4,
      enumTextField: EnumTextField.verifyCode,
      focusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister4
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword4,
      isCircularBoarder: true,
    );
  }

  Widget verificationCode3(bool register, BuildContext context) {
    return TextFieldWidget(
      controller: register
          ? AuthenticationCubit.get(context)
          .editingControllerValidationRegister3
          : AuthenticationCubit.get(context)
          .editingControllerCodeValidationResetPassword3,
      formKey: register
          ? AuthenticationCubit.get(context).globalKeyValidationRegister3
          : AuthenticationCubit.get(context)
          .globalKeyValidationResetPassword3,
      enumTextField: EnumTextField.verifyCode,
      focusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister3
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword3,
      nextFocusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister4
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword4,
      isCircularBoarder: true,
    );
  }

  Widget verificationCode2(bool register, BuildContext context) {
    return TextFieldWidget(
      controller: register
          ? AuthenticationCubit.get(context)
          .editingControllerValidationRegister2
          : AuthenticationCubit.get(context)
          .editingControllerCodeValidationResetPassword2,
      formKey: register
          ? AuthenticationCubit.get(context).globalKeyValidationRegister2
          : AuthenticationCubit.get(context)
          .globalKeyValidationResetPassword2,
      enumTextField: EnumTextField.verifyCode,
      focusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister2
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword2,
      nextFocusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister3
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword3,
      isCircularBoarder: true,
    );
  }

  Widget verificationCode1(bool register, BuildContext context) {
    return TextFieldWidget(
      controller: register
          ? AuthenticationCubit.get(context)
          .editingControllerValidationRegister1
          : AuthenticationCubit.get(context)
          .editingControllerCodeValidationResetPassword1,
      formKey: register
          ? AuthenticationCubit.get(context).globalKeyValidationRegister1
          : AuthenticationCubit.get(context)
          .globalKeyValidationResetPassword1,
      enumTextField: EnumTextField.verifyCode,
      focusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister1
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword1,
      nextFocusNode: register
          ? AuthenticationCubit.get(context).focusNodeValidationRegister2
          : AuthenticationCubit.get(context)
          .focusNodeValidationResetPassword2,
      isCircularBoarder: true,
    );
  }



  BlocConsumer buttonConfirm(
      BuildContext context, bool register) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnLoadingVerifyCodeState ||
            current is OnVerifyCodeErrorState ||
            current is OnVerifyCodeSuccessState ||
            current is OnVerifyCodeCatchErrorState ) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnVerifyCodeSuccessState) {
          if (register) {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const  BottomNavigationScreen()),
                    (route) => false);
          } else {
            AuthenticationCubit.get(context).timer!.cancel();
            KConstant.navigateReplacementToNextScreen(context, ResetPasswordScreen(email: email,name: name,));
          }
        } else if (state is OnVerifyCodeErrorState) {
          KConstant.toast(state.errorMessage);
        } else if (state is OnVerifyCodeCatchErrorState) {
          KConstant.navigateToNextScreen(context,const ErrorScreen());
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(bottom:MediaQuery.of(context).size.height*.03),
          child: Button(
            state: state is OnLoadingVerifyCodeState
                ? "OnLoadingState"
                : "notOnLoadingState",
            child: const Text(AppStrings.textConfirm),
            onPressed: () {
    if (MyConnectivity.isOnline()) {
                  if (register) {
                    if (!AuthenticationCubit
                        .get(context)
                        .globalKeyValidationRegister1
                        .currentState!
                        .validate() ||
                        !AuthenticationCubit
                            .get(context)
                            .globalKeyValidationRegister2
                            .currentState!
                            .validate() ||
                        !AuthenticationCubit.get(context)
                            .globalKeyValidationRegister3
                            .currentState!
                            .validate() ||
                        !AuthenticationCubit.get(context)
                            .globalKeyValidationRegister4
                            .currentState!
                            .validate()) {
                      return;
                    }
                    FocusScope.of(context).unfocus();
                    AuthenticationCubit.get(context)
                        .globalKeyValidationRegister1
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context)
                        .globalKeyValidationRegister2
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context)
                        .globalKeyValidationRegister3
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context)
                        .globalKeyValidationRegister4
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context).verifyCodeRegisterTrueOrFalse();
                  } else if (!register) {
                    if (!AuthenticationCubit
                        .get(context)
                        .globalKeyValidationResetPassword1
                        .currentState!
                        .validate() ||
                        !AuthenticationCubit
                            .get(context)
                            .globalKeyValidationResetPassword2
                            .currentState!
                            .validate() ||
                        !AuthenticationCubit.get(context)
                            .globalKeyValidationResetPassword3
                            .currentState!.validate() ||
                        !AuthenticationCubit.get(context)
                            .globalKeyValidationResetPassword4
                            .currentState!
                            .validate()) {
                      return;
                    }
                    FocusScope.of(context).unfocus();
                    AuthenticationCubit.get(context)
                        .globalKeyValidationResetPassword1
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context)
                        .globalKeyValidationResetPassword2
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context)
                        .globalKeyValidationResetPassword3
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context)
                        .globalKeyValidationResetPassword4
                        .currentState!
                        .save;
                    AuthenticationCubit.get(context).verifyCodeForgetPasswordTrueOrFalse();
                  }
                } else {
                  KConstant.toast(AppStrings.errorToast);
                }
            }
          ),
        );
      },
    );
  }
}
