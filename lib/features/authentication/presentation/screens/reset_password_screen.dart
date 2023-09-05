import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/Authentication/presentation/Widgets/app_bar_authentication.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/button.dart';

class ResetPasswordScreen extends StatelessWidget {
  final String email;
  final String name;
  final NetworkInfo networkInfo;

  ResetPasswordScreen({required this.email, required this.name, super.key})
      : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0.w),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQueryValues(context).height * .035),
                  title(context),
                  SizedBox(height: MediaQueryValues(context).height * .02),
                  text(context, name),
                  SizedBox(height: MediaQueryValues(context).height * .06),
                  resetPasswordBlocConsumer(),
                  SizedBox(height: MediaQueryValues(context).height * .025),
                  resetConfirmPasswordBlocConsumer(),
                  SizedBox(height: MediaQueryValues(context).height * .45),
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
      AppStrings.resetPasswordTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text text(BuildContext context, String name) {
    return Text(
      AppStrings.resetPasswordText(name),
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  BlocBuilder<AuthenticationCubit, AuthenticationState>
      resetPasswordBlocConsumer() {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnObscureTextChangedResetPasswordState ||
            current is OnObscureTextChangedLoadingState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        return resetPasswordTextField(context);
      },
    );
  }

  BlocBuilder<AuthenticationCubit, AuthenticationState>
      resetConfirmPasswordBlocConsumer() {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnObscureTextChangedConfirmResetPasswordState ||
            current is OnObscureTextChangedLoadingState) {
          return true;
        } else {
          return false;
        }
      },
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
      enumTextField: EnumTextField.confirmPasswordAuth,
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
      buildWhen: (previous, current) {
        if ((current is OnLoadingResetPasswordState ||
            current is OnResetPasswordErrorState ||
            current is OnResetPasswordSuccessState)) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnResetPasswordErrorState) {
          KConstant.errorAlertDialog(context, ImageAsset.errorImage,
              AppStrings.errorText, state.errorMessage);
        } else if (state is OnResetPasswordSuccessState) {
          Navigator.of(context).pop();
        } else if (state is OnResetPasswordCatchErrorState) {
          KConstant.errorAlertDialog(
              context, ImageAsset.errorImage, AppStrings.error404Text, null);
        }
      },
      builder: (context, state) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQueryValues(context).height * .03),
          child: Button(
              state: state is OnLoadingResetPasswordState
                  ? AppStrings.onLoadingState
                  : AppStrings.notOnLoadingState,
              child: const Text(
                AppStrings.textConfirm,
              ),
              onPressed: () async {
                if (await networkInfo.isOnline) {
                  if (state is! OnLoadingResetPasswordState) {
                    if (context.mounted) {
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
                      return;
                    }
                  }
                } else {
                  if (context.mounted) {
                    KConstant.errorAlertDialog(
                        context,
                        ImageAsset.networkErrorImage,
                        AppStrings.netWorkErrorText,
                        null);
                  } else {
                    return;
                  }
                }
              }),
        );
      },
    );
  }
}
