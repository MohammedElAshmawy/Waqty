import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/errors_and_success_response/errors_screen/error_screen.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/home/presentation/screens/bottom_navigation_screen.dart';
import '../Widgets/app_bar_authentication.dart';
import '../Widgets/button.dart';
import 'package:wqty/core/widgets/text_field.dart';
import '../widgets/text_span_have_account.dart';
import 'forget_password_screen.dart';
import 'register_screen.dart';


class SignInScreen extends StatelessWidget {
  const SignInScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData = MediaQuery.of(context);
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w,),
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
                  SizedBox(height: queryData.size.height*.01),
                  text(context),
                  SizedBox(height: queryData.size.height*.035),
                  emailTextFieldWidget(context),
                  SizedBox(
                    height: queryData.size.height*.03,
                  ),
                  passwordBlocConsumer(),
                  SizedBox(
                    height: MediaQuery.of(context).size.height*.03,
                  ),
                  forgetPassword(context),
                  SizedBox(
                    height: MediaQuery.of(context).size.height*.026,
                  ),
                  buttonSignIn(context),
                  SizedBox(height: queryData.size.height*.35),
                ],
              ),
              textSpanHaveAccountOrRegister(context),
            ],
          ),
        ),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      AppStrings.signInScreenTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      AppStrings.signInScreenText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: MediaQuery.of(context).size.height>500?26.sp:20.sp,
           color: KColors.blackColorWithNotOpacity
          ),
    );
  }

  Widget emailTextFieldWidget(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailFormKeySignIn,
      enumTextField: EnumTextField.email,
      controller:
          AuthenticationCubit.get(context).emailEditingControllerSignIn,
      isCircularBoarder: true,
    );
  }

  BlocConsumer passwordBlocConsumer() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnObscureTextChangedSignInState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return passwordTextFieldWidget(context);
      },
    );
  }

  Widget passwordTextFieldWidget(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).passwordFormKeySignIn,
      enumTextField: EnumTextField.password,
      controller:
          AuthenticationCubit.get(context).passwordEditingControllerSignIn,
      obscureText: AuthenticationCubit.get(context).obscureText[0],
      functionVisibility: () =>
          AuthenticationCubit.get(context).changeObscureText(signIn: true),
      isCircularBoarder: true,
    );
  }

  Row forgetPassword(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        InkWell(
          onTap: () {
            AuthenticationCubit.get(context).clearTextController();
            KConstant.navigateToNextScreen(
              context,
              const ForgetPasswordScreen(),
            );
          },
          child: Text(
            AppStrings.signInForgetPassword,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 11.sp,
                  decoration: TextDecoration.underline,
                  color: KColors.blackColorWithNotOpacity,
                ),
          ),
        ),
      ],
    );
  }

  BlocConsumer buttonSignIn(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
        buildWhen: (previous, current) {
      if ((current is OnLoadingLoginState ||
          current is OnLoginErrorState ||
          current is OnLoginSuccessState ||
          current is OnLoginCatchErrorState)) {
        return true;
      } else {
        return false;
      }
    }, listener: (context, state) async {
      if (state is OnLoginErrorState) {
        KConstant.toast(state.errorMessage);
      } else if (state is OnLoginSuccessState) {
        CacheHelper.setDataInShared(key: 'token', value: state.data.token.accessToken);
        CacheHelper.setDataInShared(key: 'image', value: state.data.image);
        CacheHelper.setDataInShared(key: 'name', value: state.data.name.split(" ")[0]);
        BottomNavBarCubit.get(context).changeIndex(0);
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (context) => const  BottomNavigationScreen()),
                (route) => false);

      } else if (state is OnLoginCatchErrorState) {
        KConstant.navigateToNextScreen(context, const ErrorScreen());
      }
    }, builder: (context, state) {
      return Button(
        state: state is OnLoadingLoginState
            ? "OnLoadingState"
            : "notOnLoadingState",
        child: const Text(
          AppStrings.textSignIn,
        ),
        onPressed: () {
          if (MyConnectivity.isOnline()) {
            if (!AuthenticationCubit.get(context)
                    .emailFormKeySignIn
                    .currentState!
                    .validate() ||
                !AuthenticationCubit.get(context)
                    .passwordFormKeySignIn
                    .currentState!
                    .validate()) {
              return;
            }
            FocusScope.of(context).unfocus();
            AuthenticationCubit.get(context)
                .emailFormKeySignIn
                .currentState!
                .save;
            AuthenticationCubit.get(context)
                .passwordFormKeySignIn
                .currentState!
                .save;
            AuthenticationCubit.get(context)
                .loginWithEmailAndPassword(context);
          } else {
            KConstant.toast(AppStrings.errorToast);
          }
        },
      );
    });
  }

  Widget textSpanHaveAccountOrRegister(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom:MediaQuery.of(context).size.height*.03),
      child: TextSpanHaveAccount(
          baseText: AppStrings.signInHaveAccount,
          otherText: AppStrings.textRegister,
          onPressed: () {
            KConstant.navigateReplacementToNextScreen(
              context,
               const RegisterScreen(),
            );
            AuthenticationCubit.get(context).clearTextController();
          }),
    );
  }
}
