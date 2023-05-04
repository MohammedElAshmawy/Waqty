import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/home/presentation/screens/bottomNavigation_screen.dart';

import '../Widgets/appBar_authentication.dart';
import '../Widgets/button.dart';
import '../Widgets/text_field.dart';
import '../Widgets/text_span_have_account.dart';
import 'forget_password_screen.dart';
import 'register_screen.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBarAuthentication(),
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Title(context),
            KConstant.expandedSizedBox(1),
            text(context),
            KConstant.expandedSizedBox(1),
            emailTextFieldWidget(context),
            KConstant.expandedSizedBox(1),
            passwordBocConsumer(),
            KConstant.expandedSizedBox(1),
            ForgetPassword(context),
            KConstant.expandedSizedBox(1),
            ButtonSignIn(context),
            KConstant.expandedSizedBox(7),
            textSpanHaveAccountOrRegister(context),
            KConstant.expandedSizedBox(1),
          ],
        ),
      ),
    );
  }

  textSpanHaveAccountOrRegister(BuildContext context) {
    return TextSpanHaveAccount(
      boarding: false,
      haveAccount: KString.signInHaveAccount,
      signInOrRegister: KString.textRegister,
      onPressed: () => KConstant.navigateReplacementToNextScreen(
        context,
        RegisterScreen(),
      ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> ButtonSignIn(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
        buildWhen: (previous,current){
          if((current is OnLoadingLoginState || current is  OnLoginErrorState ||current is OnLoginSuccessState)){
            return true;
          }else{
            return false;
          }
        },
        listener: (context, state) async {
      if (state is OnLoginErrorState) {
        KConstant.toast(state.errorMessage);
      } else if (state is OnLoginSuccessState) {
        final prefs = await SharedPreferences.getInstance();
        prefs.setString('token', state.data.token.accessToken);
        KApiConstant.userToken = state.data.token.accessToken;
        ///
        KConstant.navigateToNextScreen(context, BottomNavigationScreen());
      } else if (state is OnCatchErrorState) {
        // KConstant.navigateToNextScreen(context, ِ());
        ///TO-DO
      }
    }, builder: (context, state) {
      return Button(
        state:state is OnLoadingLoginState ? "OnLoadingState":"notOnLoadingState",
        child: Text(
          KString.textSignIn,
        ),
        onPressed: () {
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
          AuthenticationCubit.get(context).loginWithEmailAndPassword(context);
        },
      );
    });
  }

  TextFieldWidget emailTextFieldWidget(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailFormKeySignIn,
      enumTextField: EnumTextField.email,
      controller: AuthenticationCubit.get(context).emailEditingControllerSignIn,
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> passwordBocConsumer() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if(current is OnObscureTextChangedSignInState){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return passwordTextFieldWidget(context);
      },
    );
  }

  TextFieldWidget passwordTextFieldWidget(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).passwordFormKeySignIn,
      enumTextField: EnumTextField.password,
      controller:
          AuthenticationCubit.get(context).passwordEditingControllerSignIn,
      obscureText: AuthenticationCubit.get(context).obscureText[0],
      functionVisibility: () =>
          AuthenticationCubit.get(context).changeObscureText(signIn: true),
    );
  }

  Row ForgetPassword(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        Padding(
          padding: const EdgeInsets.only(right: 32),
          child: InkWell(
            onTap: () => KConstant.navigateToNextScreen(
              context,
              ForgetPasswordScreen(),
            ),
            child: Text(
              KString.signInForgetPassword,
              style: Theme.of(context).textTheme.headline5,
            ),
          ),
        ),
      ],
    );
  }

  Text text(BuildContext context) {
    return Text(
      KString.signInScreenText,
      style: Theme.of(context).textTheme.subtitle2,
    );
  }

  Text Title(BuildContext context) {
    return Text(
      KString.signInScreenTitle,
      style: Theme.of(context).textTheme.subtitle1,
    );
  }
}
