import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:toast/toast.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/home/presentation/screens/bottom_navigation_screen.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import '../Widgets/app_bar_authentication.dart';
import '../Widgets/button.dart';
import 'package:wqty/core/widgets/text_field.dart';
import '../widgets/text_span_have_account.dart';
import 'forget_password_screen.dart';
import 'register_screen.dart';


class SignInScreen extends StatelessWidget {

   SignInScreen({Key? key}) : super(key: key);

    bool? connected;

  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData = MediaQuery.of(context);
    ToastContext().init(context);
    KSize().init(context);

    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: OfflineBuilder(
        connectivityBuilder: (BuildContext context,
            ConnectivityResult connectivity, Widget child) {
          connected = connectivity != ConnectivityResult.none;
          return SizedBox(
            height: queryData.size.height -
                const AppBarAuthentication().preferredSize.height -
                queryData.padding.top,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                  horizontal: KSize.screenWidth > 400
                      ? 32
                      : KSize.getProportionateScreenWidth(24)),
              child: SizedBox(
                height: queryData.size.height > 500
                    ? queryData.size.height -
                        const AppBarAuthentication().preferredSize.height -
                        queryData.padding.top
                    : queryData.size.height > 350
                        ? KSize.getProportionateScreenHeight(850)
                        : KSize.getProportionateScreenHeight(900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(20),
                    ),
                    title(context),
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(20),
                    ),
                    text(context),
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(20),
                    ),
                    emailTextFieldWidget(context),
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(20),
                    ),
                    passwordBlocConsumer(),
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(20),
                    ),
                    forgetPassword(context),
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(20),
                    ),
                    buttonSignIn(context),
                    const Spacer(),
                    textSpanHaveAccountOrRegister(context),
                    SizedBox(
                      height: KSize.getProportionateScreenHeight(30),
                    ),
                  ],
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
      KString.signInScreenTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 26
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(26)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .05,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      KString.signInScreenText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 24
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(24)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .04,
          ),
    );
  }

  Widget emailTextFieldWidget(BuildContext context) {
    return SizedBox(
      height: KSize.getProportionateScreenHeight(70),
      child: TextFieldWidget(
        formKey: AuthenticationCubit.get(context).emailFormKeySignIn,
        enumTextField: EnumTextField.email,
        controller:
            AuthenticationCubit.get(context).emailEditingControllerSignIn,
        isCircularBoarder: true,
      ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState>
      passwordBlocConsumer() {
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
    return SizedBox(
      height: KSize.getProportionateScreenHeight(70),
      child: TextFieldWidget(
        formKey: AuthenticationCubit.get(context).passwordFormKeySignIn,
        enumTextField: EnumTextField.password,
        controller:
            AuthenticationCubit.get(context).passwordEditingControllerSignIn,
        obscureText: AuthenticationCubit.get(context).obscureText[0],
        functionVisibility: () =>
            AuthenticationCubit.get(context).changeObscureText(signIn: true),
        isCircularBoarder: true,
      ),
    );
  }

  Row forgetPassword(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        Padding(
          padding: EdgeInsets.only(
              right: KSize.screenWidth > 400
                  ? 24
                  : KSize.getProportionateScreenWidth(24)),
          child: InkWell(
            onTap: () {
              AuthenticationCubit.get(context).clearTextController();
              KConstant.navigateToNextScreen(
                context,
                 ForgetPasswordScreen(),
              );
            },
            child: Text(
              KString.signInForgetPassword,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: (KSize.screenWidth > 400 &&
                            KSize.screenHeight > 550)
                        ? 15
                        : KSize.screenWidth > 400
                            ? KSize.getProportionateScreenHeight(15)
                            : ((KSize.screenWidth + KSize.screenHeight) / 2) *
                                .027,
                    decoration: TextDecoration.underline,
                    color: KColors.babyDarkColor,
                  ),
            ),
          ),
        ),
      ],
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonSignIn(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
        buildWhen: (previous, current) {
      if ((current is OnLoadingLoginState ||
          current is OnLoginErrorState ||
          current is OnLoginSuccessState ||
          current is OnCatchErrorState)) {
        return true;
      } else {
        return false;
      }
    }, listener: (context, state) async {
      if (state is OnLoginErrorState) {
        KConstant.toast(state.errorMessage);
      } else if (state is OnLoginSuccessState) {
        KConstant.setDataInShared(key: 'token', value: state.data.token.accessToken);
        KConstant.setDataInShared(key: 'name', value: state.data.name.split(" ")[0]);
        KConstant.navigateReplacementToNextScreen(
            context,const BottomNavigationScreen());
      } else if (state is OnCatchErrorState) {

        // KConstant.navigateToNextScreen(context, const ErrorScreen());
      }
    }, builder: (context, state) {
      return Center(
        child: Button(
          state: state is OnLoadingLoginState
              ? "OnLoadingState"
              : "notOnLoadingState",
          child: const Text(
            KString.textSignIn,
          ),
          onPressed: () {
            if (connected!) {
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
              KConstant.toast(KString.errorToast);
            }
          },
        ),
      );
    });
  }

  textSpanHaveAccountOrRegister(BuildContext context) {
    return TextSpanHaveAccount(
        baseText: KString.signInHaveAccount,
        otherText: KString.textRegister,
        onPressed: () {
          KConstant.navigateReplacementToNextScreen(
            context,
             RegisterScreen(),
          );
          AuthenticationCubit.get(context).clearTextController();
        });
  }
}
