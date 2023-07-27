import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/Authentication/presentation/Screens/sign_in_screen.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/utils/app_constant.dart';

import 'package:wqty/core/widgets/text_field.dart';
import '../Widgets/app_bar_authentication.dart';
import '../Widgets/button.dart';
import '../widgets/text_span_have_account.dart';
import 'gender_screen.dart';

class RegisterScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

  RegisterScreen({super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQueryValues(context).height * .05),
                  title(context),
                  SizedBox(height: MediaQueryValues(context).height * .005),
                  text(context),
                  SizedBox(height: MediaQueryValues(context).height * .04),
                  firstNameAndLastName(context),
                  SizedBox(height: 10.h),
                  emailTextField(context),
                  SizedBox(height: 10.h),
                  codeAndPhone(context),
                  SizedBox(height: 10.h),
                  passwordField(),
                  SizedBox(height: MediaQueryValues(context).height * .04),
                  nextButton(context),
                  SizedBox(height: MediaQueryValues(context).height * .28),
                ],
              ),
              methodTextSpanHaveAccountOrSignIn(context),
            ],
          ),
        ),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      AppStrings.registerScreenTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      AppStrings.registerScreenText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
          ),
    );
  }

  Row firstNameAndLastName(context) {
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: TextFieldWidget(
            formKey:
                AuthenticationCubit.get(context).firstNameRegisterGlobalKey,
            enumTextField: EnumTextField.firstName,
            controller: AuthenticationCubit.get(context)
                .firstNameEditingControllerRegister,
            isCircularBoarder: true,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          flex: 7,
          child: TextFieldWidget(
            formKey: AuthenticationCubit.get(context).lastNameRegisterGlobalKey,
            enumTextField: EnumTextField.lastName,
            controller: AuthenticationCubit.get(context)
                .lastNameEditingControllerRegister,
            isCircularBoarder: true,
          ),
        ),
      ],
    );
  }

  Widget emailTextField(context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailRegisterGlobalKey,
      enumTextField: EnumTextField.email,
      controller:
          AuthenticationCubit.get(context).emailEditingControllerRegister,
      isCircularBoarder: true,
    );
  }

  Row codeAndPhone(context) {
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: TextFieldWidget(
            formKey: AuthenticationCubit.get(context).codeRegisterGlobalKey,
            enumTextField: EnumTextField.stateCode,
            isCircularBoarder: true,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          flex: 25,
          child: TextFieldWidget(
            formKey: AuthenticationCubit.get(context).phoneRegisterGlobalKey,
            enumTextField: EnumTextField.phone,
            controller:
                AuthenticationCubit.get(context).phoneEditingControllerRegister,
            isCircularBoarder: true,
          ),
        ),
      ],
    );
  }

  BlocBuilder passwordField() {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnObscureTextChangedRegisterState ||
            current is OnObscureTextChangedLoadingState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        return TextFieldWidget(
          formKey: AuthenticationCubit.get(context).passwordRegisterGlobalKey,
          enumTextField: EnumTextField.password,
          controller: AuthenticationCubit.get(context)
              .passwordEditingControllerRegister,
          obscureText: AuthenticationCubit.get(context).obscureText[1],
          functionVisibility: () => AuthenticationCubit.get(context)
              .changeObscureText(register: true),
          isCircularBoarder: true,
        );
      },
    );
  }

  BlocConsumer nextButton(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnLoadingRegisterState ||
            current is OnRegisterErrorState ||
            current is OnRegisterSuccessState ||
            current is OnRegisterCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) async {
        if (state is OnRegisterCatchErrorState) {
          KConstant.errorAlertDialog(
              context, ImageAsset.errorImage, AppStrings.error404Text, null);
        } else if (state is OnRegisterSuccessState) {
          CacheHelper.setDataInShared(
              key: AppStrings.saveTokenToShared,
              value: state.data.user.token.accessToken);
          CacheHelper.setDataInShared(
              key: AppStrings.saveNameToShared,
              value: state.data.user.name.split(" ")[0]);

          ///
          KConstant.navigateReplacementToNextScreen(context, GenderScreen());
        } else if (state is OnRegisterErrorState) {
          KConstant.errorAlertDialog(context, ImageAsset.errorImage,
              AppStrings.errorText, state.errorMessage);
        }
      },
      builder: (context, state) {
        return Center(
          child: Button(
              state: state is OnLoadingRegisterState
                  ? AppStrings.onLoadingState
                  : AppStrings.notOnLoadingState,
              child: const Text(
                AppStrings.textNext,
              ),
              onPressed: () async {
                if (await networkInfo.isOnline) {
                  if (state is! OnLoadingRegisterState) {
                    if (context.mounted) {
                      if (!AuthenticationCubit.get(context)
                              .firstNameRegisterGlobalKey
                              .currentState!
                              .validate() ||
                          !AuthenticationCubit.get(context)
                              .lastNameRegisterGlobalKey
                              .currentState!
                              .validate() ||
                          !AuthenticationCubit.get(context)
                              .emailRegisterGlobalKey
                              .currentState!
                              .validate() ||
                          !AuthenticationCubit.get(context)
                              .phoneRegisterGlobalKey
                              .currentState!
                              .validate() ||
                          !AuthenticationCubit.get(context)
                              .passwordRegisterGlobalKey
                              .currentState!
                              .validate()) {
                        return;
                      }
                      FocusScope.of(context).unfocus();
                      AuthenticationCubit.get(context)
                          .firstNameRegisterGlobalKey
                          .currentState!
                          .save;
                      AuthenticationCubit.get(context)
                          .lastNameRegisterGlobalKey
                          .currentState!
                          .save;
                      AuthenticationCubit.get(context)
                          .emailRegisterGlobalKey
                          .currentState!
                          .save;
                      AuthenticationCubit.get(context)
                          .phoneRegisterGlobalKey
                          .currentState!
                          .save;
                      AuthenticationCubit.get(context)
                          .passwordRegisterGlobalKey
                          .currentState!
                          .save;
                      AuthenticationCubit.get(context).register();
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

  Padding methodTextSpanHaveAccountOrSignIn(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQueryValues(context).height * .03),
      child: TextSpanHaveAccount(
        baseText: AppStrings.registerHaveAccount,
        otherText: AppStrings.textSignIn,
        onPressed: () => KConstant.navigateReplacementToNextScreen(
          context,
          SignInScreen(),
        ),
      ),
    );
  }
}
