import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Widgets/app_bar_authentication.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/button.dart';

class ResetPasswordScreen extends StatelessWidget {
  final String email;
  final String name;

   const ResetPasswordScreen({required this.email,required this.name, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    MediaQueryData queryData = MediaQuery.of(context);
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
                  SizedBox(
                    height: queryData.size.height*.035,
                  ),
                  title(context),
                  SizedBox(
                    height: queryData.size.height*.02,
                  ),
                  text(context, name),
                  SizedBox(
                    height: queryData.size.height*.06,
                  ),
                  resetPasswordBlocConsumer(),
                  SizedBox(
                    height: queryData.size.height*.025,
                  ),
                  resetConfirmPasswordBlocConsumer(),
                  SizedBox(
                    height: queryData.size.height*.45,
                  ),
                ],
              ),
              buttonConfirm(context),
            ],
          ),
        ),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      KString.resetPasswordTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
          color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  Text text(BuildContext context,String name) {
    return Text(
      KString.resetPasswordText(name),
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
            color: KColors.blackColorWithNotOpacity,

          ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState>
  resetPasswordBlocConsumer() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if(current is OnObscureTextChangedResetPasswordState){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return resetPasswordTextField(context);
      },
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState>
      resetConfirmPasswordBlocConsumer() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if(current is OnObscureTextChangedConfirmResetPasswordState){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return resetConfirmPassword(
            context,
            AuthenticationCubit.get(context)
                .passwordEditingControllerResetPassword
                .text);
      },
    );
  }

  Widget resetPasswordTextField(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).passwordFormKeyResetPassword,
      enumTextField: EnumTextField.password,
      controller: AuthenticationCubit.get(context)
          .passwordEditingControllerResetPassword,
      obscureText: AuthenticationCubit.get(context).obscureText[2],
      functionVisibility: () => AuthenticationCubit.get(context)
          .changeObscureText(resetPassword: true),
      isCircularBoarder: true,
    );
  }

  Widget resetConfirmPassword(BuildContext context, String password) {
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
      isCircularBoarder: true,
    );
  }



  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonConfirm(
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
          Navigator.of(context).pop();
        } else if (state is OnResetPasswordCatchErrorState) {
          KConstant.navigateToNextScreen(context, const ErrorScreen());
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(bottom:MediaQuery.of(context).size.height*.03),
          child: Button(
              state: state is OnLoadingResetPasswordState ? "OnLoadingState":"notOnLoadingState",
              child:const Text(
                KString.textConfirm,
              ),
              onPressed: () {
                if (MyConnectivity.isOnline()) {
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
                  AuthenticationCubit.get(context).resetPassword(email);
                } else {
                  KConstant.toast(KString.errorToast);
                }

              }),
        );
      },
    );
  }


}
