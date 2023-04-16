import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Screens/sign_in_screen.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../../../core/theme/app_colors/app_colors_white_theme.dart';
import '../../../core/utils/app_strings.dart';
import '../Widgets/appBar_authentication.dart';
import '../Widgets/button.dart';
import '../Widgets/text_field.dart';
import '../Widgets/text_span_have_account.dart';
import 'gender_screen.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);

    return Scaffold(
        backgroundColor: KColors.backgroundColor,
        appBar: AppBarAuthentication(),
        body: Container(
          height: 640,
          child: registerBody(context),
        ));
  }

  SingleChildScrollView registerBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KConstant.sizedBox(40),
          Title(context),
          KConstant.sizedBox(5),
          text(context),
          KConstant.sizedBox(40),
          firstNameAndLastName(context),
          KConstant.sizedBox(15),
          emailTextField(context),
          KConstant.sizedBox(10),
          codeAndPhone(context),
          KConstant.sizedBox(10),
          passwordField(),
          KConstant.sizedBox(35),
          NextButton(context),
          KConstant.sizedBox(100),
          MethodTextSpanHaveAccountOrSignIn(context),
          KConstant.sizedBox(20),
        ],
      ),
    );
  }

  TextSpanHaveAccount MethodTextSpanHaveAccountOrSignIn(BuildContext context) {
    return TextSpanHaveAccount(
      boarding: false,
      haveAccount: KString.registerHaveAccount,
      signInOrRegister: KString.textSignIn,
      onPressed: () => KConstant.navigateReplacementToNextScreen(
        context,
        SignInScreen(),
      ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> NextButton(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if((current is OnLoadingRegisterState || current is  OnGenderErrorState ||current is OnGenderSuccessState)){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) async {
        if (state is OnRegisterErrorState) {
          KConstant.toast(state.errorMessage);
        } else if (state is OnRegisterSuccessState) {
          final prefs = await SharedPreferences.getInstance();
          prefs.setString('token', state.data.user.token.accessToken);
          KApiConstant.userToken = state.data.user.token.accessToken;

          KConstant.navigateToNextScreen(context, GenderScreen());
        } else if (state is OnCatchErrorState) {
          // KConstant.navigateToNextScreen(context, ِ());
          ///TO-DO
        }
      },
      builder: (context, state) {
        return Center(
          child: Button(
              state: state is OnLoadingRegisterState ? "OnLoadingState":"notOnLoadingState",
              child: Text(
                KString.textNext,
              ),
              onPressed: () {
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
                print("Button Next");
                AuthenticationCubit.get(context).register();
              }),
        );
      },
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> passwordField() {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if(current is OnObscureTextChangedRegisterState){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return TextFieldWidget(
          formKey: AuthenticationCubit.get(context).passwordRegisterGlobalKey,
          enumTextField: EnumTextField.password,
          controller: AuthenticationCubit.get(context)
              .passwordEditingControllerRegister,
          obscureText: AuthenticationCubit.get(context).obscureText[1],
          functionVisibility: () => AuthenticationCubit.get(context)
              .changeObscureText(register: true),
        );
      },
    );
  }

  TextFieldWidget emailTextField(context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailRegisterGlobalKey,
      enumTextField: EnumTextField.email,
      controller:
          AuthenticationCubit.get(context).emailEditingControllerRegister,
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
            controller:
                AuthenticationCubit.get(context).codeEditingControllerRegister,
          ),
        ),
        KConstant.expandedSizedBox(1),
        Expanded(
          flex: 25,
          child: TextFieldWidget(
            formKey: AuthenticationCubit.get(context).phoneRegisterGlobalKey,
            enumTextField: EnumTextField.phone,
            controller:
                AuthenticationCubit.get(context).phoneEditingControllerRegister,
          ),
        ),
      ],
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
          ),
        ),
        KConstant.expandedSizedBox(1),
        Expanded(
          flex: 7,
          child: TextFieldWidget(
            formKey: AuthenticationCubit.get(context).lastNameRegisterGlobalKey,
            enumTextField: EnumTextField.lastName,
            controller: AuthenticationCubit.get(context)
                .lastNameEditingControllerRegister,
          ),
        ),
      ],
    );
  }

  Text Title(BuildContext context) {
    return Text(
      KString.registerScreenTitle,
      style: Theme.of(context).textTheme.subtitle1,
    );
  }

  Text text(BuildContext context) {
    return Text(
      KString.registerScreenText,
      style: Theme.of(context).textTheme.subtitle2,
    );
  }
}
