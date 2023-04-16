import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Screens/sign_in_screen.dart';
import 'package:wqty/Authentication/presentation/Widgets/appBar_authentication.dart';
import 'package:wqty/authentication/presentation/Widgets/text_field.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/button.dart';

class ResetPasswordScreen extends StatelessWidget {
  final String email;
  final String code;

  const ResetPasswordScreen({required this.email, required this.code, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);

    return Scaffold(
      appBar: AppBarAuthentication(),
      body: Padding(
        padding: const EdgeInsets.only(right: 24, left: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Title(context),
            KConstant.expandedSizedBox(0),
            text(context),
            KConstant.expandedSizedBox(1),
            resetPasswordBlocConsumer(),
            KConstant.expandedSizedBox(1),
            resetConfirmPasswordBlocConsumer(),
            KConstant.expandedSizedBox(6),
            ButtonConfirm(context),
            KConstant.expandedSizedBox(1),
          ],
        ),
      ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState>
      resetConfirmPasswordBlocConsumer() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      listener: (context, state) {},
      builder: (context, state) {
        // print(AuthenticationCubit.get(context)
        //     .passwordEditingControllerResetPassword
        //     .text);
        print("hello22222");
        return resetConfirmPassword(
            context,
            AuthenticationCubit.get(context)
                .passwordEditingControllerResetPassword
                .text);
      },
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState>
      resetPasswordBlocConsumer() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      listener: (context, state) {},
      builder: (context, state) {
        print("hellooooo1111");
        return resetPasswordTextField(context);
      },
    );
  }

  TextFieldWidget resetConfirmPassword(BuildContext context, String password) {
    return TextFieldWidget(
      formKey:
          AuthenticationCubit.get(context).confirmPasswordFormKeyResetPassword,
      enumTextField: EnumTextField.confirmPassword,
      controller: AuthenticationCubit.get(context)
          .confirmPasswordEditingControllerResetPassword,
      obscureText: AuthenticationCubit.get(context).obscureText[3],
      functionVisibility: () => AuthenticationCubit.get(context)
          .changeObscureText(confirmResetPassword: true),
      passwordToConfirm: password,
    );
  }

  TextFieldWidget resetPasswordTextField(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).passwordFormKeyResetPassword,
      enumTextField: EnumTextField.password,
      controller: AuthenticationCubit.get(context)
          .passwordEditingControllerResetPassword,
      obscureText: AuthenticationCubit.get(context).obscureText[2],
      functionVisibility: () => AuthenticationCubit.get(context)
          .changeObscureText(resetPassword: true),
    );
  }

  ///
  BlocConsumer<AuthenticationCubit, AuthenticationState> ButtonConfirm(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if((current is OnLoadingResetPasswordState || current is  OnResetPasswordErrorState ||current is OnResetPasswordSuccessState)){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnResetPasswordErrorState) {
          KConstant.toast(state.errorMessage);
        } else if (state is OnResetPasswordSuccessState) {
          ///
          KConstant.navigateReplacementToNextScreen(context, SignInScreen());
        } else if (state is OnCatchErrorState) {
          // KConstant.navigateToNextScreen(context, ِ());
          ///TO-DO
        }
      },
      builder: (context, state) {
        print("reset button");
        return Center(
          child: Button(
              state: state is OnLoadingResetPasswordState ? "OnLoadingState":"notOnLoadingState",
              child: Text(
                KString.textConfirm,
              ),
              onPressed: () {
                if (!AuthenticationCubit.get(context)
                        .passwordFormKeyResetPassword
                        .currentState!
                        .validate() ||
                    !AuthenticationCubit.get(context)
                        .confirmPasswordFormKeyResetPassword
                        .currentState!
                        .validate()) {
                  return;
                }
                FocusScope.of(context).unfocus();
                AuthenticationCubit.get(context)
                    .passwordFormKeyResetPassword
                    .currentState!
                    .save;
                AuthenticationCubit.get(context)
                    .confirmPasswordFormKeyResetPassword
                    .currentState!
                    .save;
                AuthenticationCubit.get(context).resetPassword(email,code);
              }),
        );
      },
    );
  }

  Text Title(BuildContext context) {
    return Text(
      KString.resetPasswordTitle,
      style: Theme.of(context).textTheme.subtitle1!,
    );
  }

  Text text(BuildContext context) {
    return Text(
      KString.resetPasswordText,
      style: Theme.of(context).textTheme.subtitle2,
    );
  }
}
