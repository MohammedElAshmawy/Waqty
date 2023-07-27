import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/authentication/presentation/Widgets/button.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/features/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/app_bar_authentication.dart';

class ForgetPasswordScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

  ForgetPasswordScreen({super.key}) : networkInfo = getIt();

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
                  SizedBox(height: MediaQueryValues(context).height * .03),
                  title(context),
                  SizedBox(height: MediaQueryValues(context).height * .025),
                  text(context),
                  SizedBox(height: MediaQueryValues(context).height * .07),
                  textFieldEmail(context),
                  SizedBox(height: MediaQueryValues(context).height * .54),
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
      AppStrings.forgetPasswordTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      AppStrings.forgetPasswordText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 24.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Widget textFieldEmail(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailFormKeyForgetPassword,
      enumTextField: EnumTextField.email,
      controller:
          AuthenticationCubit.get(context).emailEditingControllerForgetPassword,
      isCircularBoarder: true,
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonConfirm(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if ((current is OnLoadingForgetPasswordState ||
            current is OnForgetPasswordErrorState ||
            current is OnForgetPasswordSuccessState ||
            current is OnForgetPasswordCatchErrorState)) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnForgetPasswordErrorState) {
          KConstant.errorAlertDialog(context, ImageAsset.errorImage,
              AppStrings.errorText, state.errorMessage);
        } else if (state is OnForgetPasswordSuccessState) {
          AuthenticationCubit.get(context).startTimer();
          KConstant.navigateReplacementToNextScreen(
              context,
              VerificationScreen(
                name: state.forgetPasswordData.name.split(" ")[0],
                email: state.forgetPasswordData.email,
                register: false,
              ));
        } else if (state is OnForgetPasswordCatchErrorState) {
          KConstant.errorAlertDialog(
              context, ImageAsset.errorImage, AppStrings.error404Text, null);
        }
      },
      builder: (context, state) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQueryValues(context).height * .03),
          child: Button(
              state: state is OnLoadingForgetPasswordState
                  ? AppStrings.onLoadingState
                  : AppStrings.notOnLoadingState,
              child: const Text(
                AppStrings.textConfirm,
              ),
              onPressed: () async {
                if (await networkInfo.isOnline) {
                  if (state is! OnLoadingForgetPasswordState) {
                    if (context.mounted) {
                      if (!AuthenticationCubit.get(context)
                          .emailFormKeyForgetPassword
                          .currentState!
                          .validate()) {
                        return;
                      }
                      FocusScope.of(context).unfocus();
                      AuthenticationCubit.get(context)
                          .emailFormKeyForgetPassword
                          .currentState!
                          .save;
                      AuthenticationCubit.get(context).forgetPassword();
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
