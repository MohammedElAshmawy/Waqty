import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Screens/sign_in_screen.dart';
import 'package:wqty/Authentication/presentation/Widgets/appBar_authentication.dart';
import 'package:wqty/authentication/presentation/Widgets/button.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/reset_password_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/app_constant.dart';
import '../Widgets/text_field.dart';

class VerificationScreen extends StatelessWidget {
  final bool register;
  final String name;
  final String email;
  final int? code;
  const VerificationScreen(
      {required this.register,
      required this.name,
      required this.email,
        this.code,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      appBar: AppBarAuthentication(),
      body: Padding(
        ///ToDo
        padding: const EdgeInsets.only(left: 24.0, right: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KConstant.expandedSizedBox(6),
            Title(context),
            KConstant.expandedSizedBox(2),
            text(context, KString.verificationTextHey + name),
            KConstant.expandedSizedBox(1),
            text(context, KString.verificationTextVerify),
            KConstant.expandedSizedBox(2),
            subText(
                context,
                KString.verificationSubTextVerification +
                    email.substring(0, (email.indexOf("@") / 2).floor()) +
                    "***" +
                    email.substring(email.indexOf("@") +
                        ((email.length - email.indexOf("@")) / 2).floor())),
            KConstant.expandedSizedBox(4),
            verifyCodeTextField(context, register),
            KConstant.expandedSizedBox(3),
            Center(child: subText(context, "Resend in 01.30")),

            ///
            KConstant.expandedSizedBox(30),
            ButtonConfirm(context, register),
            KConstant.expandedSizedBox(3),
          ],
        ),
      ),
    );
  }

  Row verifyCodeTextField(BuildContext context, bool register) {
    return Row(
      children: [
        verificationCode1(register, context),
        KConstant.expandedSizedBox(2),
        verificationCode2(register, context),
        KConstant.expandedSizedBox(2),
        verificationCode3(register, context),
        KConstant.expandedSizedBox(2),
        verificationCode4(register, context),
      ],
    );
  }

  Expanded verificationCode4(bool register, BuildContext context) {
    return Expanded(
      flex: 6,
      child: TextFieldWidget(
        controller: register
            ? AuthenticationCubit.get(context)
            .EditingControllerValidationRegister4
            : AuthenticationCubit.get(context)
            .EditingControllerCodeValidationResetPassword4,
        formKey: register
            ? AuthenticationCubit.get(context).GlobalKeyValidationRegister4
            : AuthenticationCubit.get(context)
            .GlobalKeyValidationResetPassword4,
        enumTextField: EnumTextField.verifyCode,
        focusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister4
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword4,
      ),
    );
  }

  Expanded verificationCode3(bool register, BuildContext context) {
    return Expanded(
      flex: 6,
      child: TextFieldWidget(
        controller: register
            ? AuthenticationCubit.get(context)
            .EditingControllerValidationRegister3
            : AuthenticationCubit.get(context)
            .EditingControllerCodeValidationResetPassword3,
        formKey: register
            ? AuthenticationCubit.get(context).GlobalKeyValidationRegister3
            : AuthenticationCubit.get(context)
            .GlobalKeyValidationResetPassword3,
        enumTextField: EnumTextField.verifyCode,
        focusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister3
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword3,
        nextFocusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister4
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword4,
      ),
    );
  }

  Expanded verificationCode2(bool register, BuildContext context) {
    return Expanded(
      flex: 6,
      child: TextFieldWidget(
        controller: register
            ? AuthenticationCubit.get(context)
            .EditingControllerValidationRegister2
            : AuthenticationCubit.get(context)
            .EditingControllerCodeValidationResetPassword2,
        formKey: register
            ? AuthenticationCubit.get(context).GlobalKeyValidationRegister2
            : AuthenticationCubit.get(context)
            .GlobalKeyValidationResetPassword2,
        enumTextField: EnumTextField.verifyCode,
        focusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister2
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword2,
        nextFocusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister3
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword3,
      ),
    );
  }

  Expanded verificationCode1(bool register, BuildContext context) {
    return Expanded(
      flex: 6,
      child: TextFieldWidget(
        controller: register
            ? AuthenticationCubit.get(context)
            .EditingControllerValidationRegister1
            : AuthenticationCubit.get(context)
            .EditingControllerCodeValidationResetPassword1,
        formKey: register
            ? AuthenticationCubit.get(context).GlobalKeyValidationRegister1
            : AuthenticationCubit.get(context)
            .GlobalKeyValidationResetPassword1,
        enumTextField: EnumTextField.verifyCode,
        focusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister1
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword1,
        nextFocusNode: register
            ? AuthenticationCubit.get(context).focusNodeValidationRegister2
            : AuthenticationCubit.get(context)
            .focusNodeValidationResetPassword2,
      ),
    );
  }

  Text Title(BuildContext context) {
    return Text(
      KString.verificationTitle,
      style: Theme.of(context).textTheme.subtitle1,
    );
  }

  Text text(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.subtitle2,
    );
  }

  Text subText(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.subtitle2!.copyWith(
            fontSize: 14,
          ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> ButtonConfirm(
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
            ///
            // KConstant.navigateReplacementToNextScreen(context, BottomNavigationScreen());
          } else {
            KConstant.navigateReplacementToNextScreen(context, ResetPasswordScreen(code:code.toString(),email: email));
          }
        } else if (state is OnVerifyCodeErrorState) {
          KConstant.toast(state.errorMessage);
          ///TO-DO
        } else if (state is OnCatchErrorState) {
          // KConstant.navigateToNextScreen(context, ِ());
          ///TO-DO
        }
      },
      builder: (context, state) {
        print("verify code buttom ");
        return Center(
          child: Button(
            state: state is OnLoadingVerifyCodeState
                ? "OnLoadingState"
                : "notOnLoadingState",
            child: Text(KString.textConfirm),
            onPressed: () {
              if (register) {
                if (!AuthenticationCubit
                    .get(context)
                    .GlobalKeyValidationRegister1
                    .currentState!
                    .validate() ||
                    !AuthenticationCubit
                        .get(context)
                        .GlobalKeyValidationRegister2
                        .currentState!
                        .validate() ||
                    !AuthenticationCubit.get(context)
                        .GlobalKeyValidationRegister3
                        .currentState!
                        .validate() ||
                    !AuthenticationCubit.get(context)
                        .GlobalKeyValidationRegister4
                        .currentState!
                        .validate()) {
                  return;
                }
                FocusScope.of(context).unfocus();
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationRegister1
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationRegister2
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationRegister3
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationRegister4
                    .currentState!
                    .save;
                AuthenticationCubit.get(context).VerifyCodeRegisterTrueOrFalse();
              } else if (!register) {
                if (!AuthenticationCubit
                    .get(context)
                    .GlobalKeyValidationResetPassword1
                    .currentState!
                    .validate() ||
                    !AuthenticationCubit
                        .get(context)
                        .GlobalKeyValidationResetPassword2
                        .currentState!
                        .validate() ||
                    !AuthenticationCubit.get(context)
                        .GlobalKeyValidationResetPassword3
                        .currentState!
                        .validate() ||
                    !AuthenticationCubit.get(context)
                        .GlobalKeyValidationResetPassword4
                        .currentState!
                        .validate()) {
                  return;
                }
                FocusScope.of(context).unfocus();
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationResetPassword1
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationResetPassword2
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationResetPassword3
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .GlobalKeyValidationResetPassword4
                    .currentState!
                    .save;
                AuthenticationCubit.get(context).VerifyCodeForgetPasswordTrueOrFalse(code.toString());
              }
            }
          ),
        );
      },
    );
  }
}
