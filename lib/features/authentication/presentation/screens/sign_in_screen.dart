import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';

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
  final NetworkInfo networkInfo;

  SignInScreen({super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar:const AppBarAuthentication(),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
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
                  SizedBox(height: MediaQueryValues(context).height * .01),
                  text(context),
                  SizedBox(height: MediaQueryValues(context).height * .035),
                  emailTextFieldWidget(context),
                  SizedBox(height: MediaQueryValues(context).height * .03),
                  passwordBlocBuilder(),
                  SizedBox(height: MediaQueryValues(context).height * .03),
                  forgetPassword(context),
                  SizedBox(height: MediaQueryValues(context).height * .026),
                  buttonSignIn(context),
                  SizedBox(height: MediaQueryValues(context).height * .35),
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
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      AppStrings.signInScreenText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
          fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
          color: KColors.blackColorMediumSize),
    );
  }

  Widget emailTextFieldWidget(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailFormKeySignIn,
      enumTextField: EnumTextField.email,
      controller: AuthenticationCubit.get(context).emailEditingControllerSignIn,
      isCircularBoarder: true,
    );
  }

  BlocBuilder passwordBlocBuilder() {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnObscureTextChangedSignInState || current is OnObscureTextChangedLoadingState) {
          return true;
        } else {
          return false;
        }
      },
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
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          onTap: () {
            AuthenticationCubit.get(context).clearTextController();
            KConstant.navigateToNextScreen(
              context,
               ForgetPasswordScreen(),
            );
          },
          child: Text(
            AppStrings.signInForgetPassword,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 11.sp,
                  height: 1.4.sp,
                  decoration: TextDecoration.underline,
                  color: KColors.babyDarkColor,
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
      if (state is OnLoginCatchErrorState) {
        KConstant.errorAlertDialog(context,ImageAsset.errorImage,AppStrings.error404Text,null);
      } else if (state is OnLoginSuccessState) {
        CacheHelper.setDataInShared(
            key: AppStrings.saveTokenToShared, value: state.data.token.accessToken);
        CacheHelper.setDataInShared(key: AppStrings.saveImageToShared, value: state.data.image);
        CacheHelper.setDataInShared(
            key: AppStrings.saveNameToShared, value: state.data.name.split(" ")[0]);
        BottomNavBarCubit.get(context).changeIndex(0);
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (context) => const BottomNavigationScreen()),
            (route) => false);
      }else if(state is OnLoginErrorState){
        KConstant.errorAlertDialog(context,ImageAsset.errorImage,AppStrings.errorText,state.errorMessage);
      }
    }, builder: (context, state) {
      return Button(
        state: state is OnLoadingLoginState
            ? AppStrings.onLoadingState
            : AppStrings.notOnLoadingState,
        child: const Text(
          AppStrings.textSignIn,
        ),
        onPressed: () async {
          if (await networkInfo.isOnline ) {
            if( state is! OnLoadingLoginState){
              if (context.mounted) {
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
                return;
              }
            }
          } else {
            if(context.mounted){
              KConstant.errorAlertDialog(context,ImageAsset.networkErrorImage,AppStrings.netWorkErrorText,null);
            }else{
              return;
            }

          }
        },
      );
    });
  }

  Widget textSpanHaveAccountOrRegister(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQueryValues(context).height * .03),
      child: TextSpanHaveAccount(
          baseText: AppStrings.signInHaveAccount,
          otherText: AppStrings.textRegister,
          onPressed: () {
            KConstant.navigateReplacementToNextScreen(
              context,
               RegisterScreen(),
            );
            AuthenticationCubit.get(context).clearTextController();
          }),
    );
  }
}
