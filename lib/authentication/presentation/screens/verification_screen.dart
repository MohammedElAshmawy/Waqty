import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Widgets/app_bar_authentication.dart';
import 'package:wqty/authentication/presentation/Widgets/button.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/reset_password_screen.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/home/presentation/screens/bottom_navigation_screen.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/app_constant.dart';
import 'package:wqty/core/widgets/text_field.dart';

class VerificationScreen extends StatelessWidget {
  final bool register;
  final String name;
  final String email;
  bool? connected;

   VerificationScreen(
      {required this.register,
      required this.name,
      required this.email,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData=MediaQuery.of(context);
    ToastContext().init(context);
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: OfflineBuilder(connectivityBuilder: (BuildContext context,
          ConnectivityResult connectivity, Widget child) {
        connected = connectivity != ConnectivityResult.none;
        return SizedBox(
          height: queryData.size.height -
              const AppBarAuthentication().preferredSize.height -
              queryData.padding.top,
          child: SingleChildScrollView(
            child: SizedBox(
              height: queryData.size.height -
                  const AppBarAuthentication().preferredSize.height -
                  queryData.padding.top,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: KSize.screenWidth > 400
                        ? 24
                        : KSize.getProportionateScreenWidth(24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: KSize.getProportionateScreenHeight(20)),
                    title(context),
                    SizedBox(height: KSize.getProportionateScreenHeight(10)),
                    text(context, KString.verificationTextHey + name),
                    SizedBox(height: KSize.getProportionateScreenHeight(10)),
                    text(context, KString.verificationTextVerify),
                    SizedBox(height: KSize.getProportionateScreenHeight(10)),
                    subText(
                        context,
                        "${KString.verificationSubTextVerification}${email.substring(0, (email.indexOf("@") / 2).floor())}***"
                        "${email.substring(email.indexOf("@") + ((email.length - email.indexOf("@")) / 2).floor())}",
                        false),
                    SizedBox(height: KSize.getProportionateScreenHeight(20)),
                    verifyCodeTextField(context, register),
                    SizedBox(height: KSize.getProportionateScreenHeight(20)),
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
                                    "${KString.verificationResendIn} ${AuthenticationCubit.get(context).minutes.toString().padLeft(2, '0')}:"
                                    "${AuthenticationCubit.get(context).second.toString().padLeft(2, '0')}",
                                    false)
                                : TextButton(
                                    child: subText(
                                        context,
                                        KString.verificationResendIn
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
                    const Spacer(),
                    buttonConfirm(context, register),
                    SizedBox(height: KSize.getProportionateScreenHeight(20)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
        child: const CircularProgressIndicator(),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      KString.verificationTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
            ? 26
            : KSize.screenWidth > 400
            ? KSize.getProportionateScreenHeight(26)
            : ((KSize.screenWidth + KSize.screenHeight) / 2) * .05,
      ),
    );
  }

  Text text(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
            ? 24
            : KSize.screenWidth > 400
            ? KSize.getProportionateScreenHeight(24):
        KSize.screenHeight > 400
      ? KSize.getProportionateScreenWidth(24)
            : ((KSize.screenWidth + KSize.screenHeight) / 2) * .036,
      ),
    );
  }

  Text subText(BuildContext context, String txt,bool resend) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        color: resend?KColors.greenColor:null,
        fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
            ? 14
            : KSize.screenWidth > 400
            ? KSize.getProportionateScreenHeight(14):
        KSize.screenHeight > 400
            ? KSize.getProportionateScreenWidth(14)
            : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
      ),
    );
  }

  Widget verifyCodeTextField(BuildContext context, bool register) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        SizedBox(
            width: KSize.screenWidth>400?60:KSize.getProportionateScreenWidth(60),
            child: verificationCode1(register, context)),
        SizedBox(width: KSize.getProportionateScreenWidth(20)),
        SizedBox(
            width: KSize.screenWidth>400?60:KSize.getProportionateScreenWidth(60),
            child: verificationCode2(register, context)),
        SizedBox(width: KSize.getProportionateScreenWidth(20)),
        SizedBox(
            width: KSize.screenWidth>400?60:KSize.getProportionateScreenWidth(60),
            child: verificationCode3(register, context)),
        SizedBox(width: KSize.getProportionateScreenWidth(20)),
        SizedBox(
            width: KSize.screenWidth>400?60:KSize.getProportionateScreenWidth(60),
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



  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonConfirm(
      BuildContext context, bool register) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if ((current is OnLoadingVerifyCodeState ||
            current is OnVerifyCodeErrorState ||
            current is OnVerifyCodeSuccessState)) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnVerifyCodeSuccessState) {
          if (register) {
            AuthenticationCubit.get(context).timer!.cancel();
            KConstant.navigateReplacementToNextScreen(context, const BottomNavigationScreen());
          } else {
            AuthenticationCubit.get(context).timer!.cancel();
            KConstant.navigateReplacementToNextScreen(context, ResetPasswordScreen(email: email,name: name,));
          }
        } else if (state is OnVerifyCodeErrorState) {
          KConstant.toast(state.errorMessage);
        } else if (state is OnCatchErrorState) {
          KConstant.navigateToNextScreen(context,const ErrorScreen());
          ///TO-DO
        }
      },
      builder: (context, state) {
        return Center(
          child: Button(
            state: state is OnLoadingVerifyCodeState
                ? "OnLoadingState"
                : "notOnLoadingState",
            child: const Text(KString.textConfirm),
            onPressed: () {
                if (connected!) {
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
                  KConstant.toast(KString.errorToast);
                }
            }
          ),
        );
      },
    );
  }
}
