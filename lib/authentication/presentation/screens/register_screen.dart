import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Screens/sign_in_screen.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';

import 'package:wqty/core/widgets/text_field.dart';
import '../../../core/theme/app_colors/app_colors_white_theme.dart';
import '../../../core/utils/app_strings.dart';
import '../Widgets/app_bar_authentication.dart';
import '../Widgets/button.dart';
import '../widgets/text_span_have_account.dart';
import 'gender_screen.dart';

class RegisterScreen extends StatelessWidget {
   RegisterScreen({Key? key}) : super(key: key);
  bool? connected;
  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData=MediaQuery.of(context);
    ToastContext().init(context);
    KSize().init(context);

    return Scaffold(
        backgroundColor: KColors.backgroundColor,
        appBar: const AppBarAuthentication(),
      body: OfflineBuilder(connectivityBuilder: (BuildContext context,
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
            physics: const BouncingScrollPhysics(),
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
                  SizedBox(height: KSize.getProportionateScreenHeight(40)),
                  title(context),
                  SizedBox(height: KSize.getProportionateScreenHeight(5)),
                  text(context),
                  SizedBox(height: KSize.getProportionateScreenHeight(40)),
                  firstNameAndLastName(context),
                  SizedBox(height: KSize.getProportionateScreenHeight(15)),
                  emailTextField(context),
                  SizedBox(height: KSize.getProportionateScreenHeight(10)),
                  codeAndPhone(context),
                  SizedBox(height: KSize.getProportionateScreenHeight(10)),
                  passwordField(),
                  SizedBox(height: KSize.getProportionateScreenHeight(35)),
                  nextButton(context),
                  const Spacer(),
                  methodTextSpanHaveAccountOrSignIn(context),
                  SizedBox(height: KSize.getProportionateScreenHeight(30)),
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
      KString.registerScreenTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 26
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(26)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .044,
          ),
    );
  }

  Text text(BuildContext context) {
    return Text(
      KString.registerScreenText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
            ? 24
            : KSize.screenWidth > 400
            ? KSize.getProportionateScreenHeight(24)
            : ((KSize.screenWidth + KSize.screenHeight) / 2) * .0333,
      ),
    );
  }

  Row firstNameAndLastName(context) {
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: SizedBox(
            height: KSize.getProportionateScreenHeight(70),
            child: TextFieldWidget(
              formKey:
              AuthenticationCubit.get(context).firstNameRegisterGlobalKey,
              enumTextField: EnumTextField.firstName,
              controller: AuthenticationCubit.get(context)
                  .firstNameEditingControllerRegister,
              isCircularBoarder: true,
            ),
          ),
        ),
         SizedBox(width: KSize.getProportionateScreenWidth(10),),
        Expanded(
          flex: 7,
          child: SizedBox(
            height: KSize.getProportionateScreenHeight(70),
            child: TextFieldWidget(
              formKey: AuthenticationCubit.get(context).lastNameRegisterGlobalKey,
              enumTextField: EnumTextField.lastName,
              controller: AuthenticationCubit.get(context)
                  .lastNameEditingControllerRegister,
              isCircularBoarder: true,
            ),
          ),
        ),
      ],
    );
  }

  SizedBox emailTextField(context) {
    return SizedBox(
      height: KSize.getProportionateScreenHeight(70),
      child: TextFieldWidget(
        formKey: AuthenticationCubit.get(context).emailRegisterGlobalKey,
        enumTextField: EnumTextField.email,
        controller:
        AuthenticationCubit.get(context).emailEditingControllerRegister,
        isCircularBoarder: true,
      ),
    );
  }

  Row codeAndPhone(context) {
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: SizedBox(
            height: KSize.getProportionateScreenHeight(70),
            child: TextFieldWidget(
                formKey: AuthenticationCubit.get(context).codeRegisterGlobalKey,
              enumTextField:  EnumTextField.stateCode,
              isCircularBoarder: true,
            ),
          ),
        ),
        SizedBox(width: KSize.getProportionateScreenWidth(10),),
        Expanded(
          flex: 25,
          child: SizedBox(
            height: KSize.getProportionateScreenHeight(70),
            child: TextFieldWidget(
              formKey: AuthenticationCubit.get(context).phoneRegisterGlobalKey,
              enumTextField: EnumTextField.phone,
              controller:
              AuthenticationCubit.get(context).phoneEditingControllerRegister,
              isCircularBoarder: true,
            ),
          ),
        ),
      ],
    );
  }

  TextSpanHaveAccount methodTextSpanHaveAccountOrSignIn(BuildContext context) {
    return TextSpanHaveAccount(
      baseText: KString.registerHaveAccount,
      otherText: KString.textSignIn,
      onPressed: () => KConstant.navigateReplacementToNextScreen(
        context,
        SignInScreen(),
      ),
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
        return SizedBox(
          height: KSize.getProportionateScreenHeight(70),
          child: TextFieldWidget(
            formKey: AuthenticationCubit.get(context).passwordRegisterGlobalKey,
            enumTextField: EnumTextField.password,
            controller: AuthenticationCubit.get(context)
                .passwordEditingControllerRegister,
            obscureText: AuthenticationCubit.get(context).obscureText[1],
            functionVisibility: () => AuthenticationCubit.get(context)
                .changeObscureText(register: true),
            isCircularBoarder: true,
          ),
        );
      },
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> nextButton(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous,current){
        if((current is OnLoadingRegisterState || current is  OnRegisterErrorState ||current is OnRegisterSuccessState)){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) async {
        if (state is OnRegisterErrorState) {
          KConstant.toast(state.errorMessage);
        } else if (state is OnRegisterSuccessState) {
          KConstant.setDataInShared(key: 'token',value: state.data.user.token.accessToken);
          KConstant.setDataInShared(key: 'name', value: state.data.user.name.split(" ")[0]);
          KConstant.navigateReplacementToNextScreen(context, GenderScreen());
        } else if (state is OnCatchErrorState) {
          KConstant.navigateToNextScreen(context,const ErrorScreen());
        }

      },
      builder: (context, state) {
        return Center(
          child: Button(
              state: state is OnLoadingRegisterState ? "OnLoadingState":"notOnLoadingState",
              child: const Text(
                KString.textNext,
              ),
              onPressed: () {
                if(connected!){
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
                }else {
                KConstant.toast(KString.errorToast);
                }

              }),
        );
      },
    );
  }










}
