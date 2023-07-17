import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/errors_and_success_response/errors_screen/error_screen.dart';
import 'package:wqty/features/authentication/presentation/Widgets/button.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/features/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/app_bar_authentication.dart';

class ForgetPasswordScreen extends StatelessWidget {
   const ForgetPasswordScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData = MediaQuery.of(context);
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
        body:Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24.0.w),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: queryData.size.height*.03),
                    title(context),
                    SizedBox(height: queryData.size.height*.025),
                    text(context),
                    SizedBox(height:queryData.size.height*.07),
                    textFieldEmail(context),
                    SizedBox(height:queryData.size.height*.54),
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
            fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
        color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      AppStrings.forgetPasswordText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize:MediaQuery.of(context).size.height>500?24.sp:20.sp,
        color: KColors.blackColorWithNotOpacity,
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
            current is OnForgetPasswordSuccessState||
            current is OnForgetPasswordCatchErrorState
        )) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnForgetPasswordErrorState) {
          KConstant.toast(state.errorMessage);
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
          KConstant.navigateToNextScreen(context, const ErrorScreen());
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).size.height*.03),
          child: Button(
              state: state is OnLoadingForgetPasswordState
                  ? "OnLoadingState"
                  : "notOnLoadingState",
              child: const Text(
                AppStrings.textConfirm,
              ),
              onPressed: () {
                if (MyConnectivity.isOnline()){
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
                  KConstant.toast(AppStrings.errorToast);
                }
              }),
        );
      },
    );
  }
}
