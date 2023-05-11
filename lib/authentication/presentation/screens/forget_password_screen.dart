import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/Authentication/presentation/Widgets/text_field.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/app_bar_authentication.dart';

class ForgetPasswordScreen extends StatelessWidget {
   ForgetPasswordScreen({Key? key}) : super(key: key);
  bool? connected;

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    MediaQueryData queryData = MediaQuery.of(context);
    ToastContext().init(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
          appBar: const AppBarAuthentication(),
          body: OfflineBuilder(
              connectivityBuilder: (BuildContext context,
                  ConnectivityResult connectivity, Widget child) {
                connected = connectivity != ConnectivityResult.none;
              return SingleChildScrollView(
                child: SizedBox(
                  height: queryData.size.height -
                      const AppBarAuthentication().preferredSize.height -
                      queryData.padding.top,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: KSize.screenWidth > 400 ? 24 : KSize.getProportionateScreenWidth(24)),
                    child: SizedBox(
                      height: queryData.size.height -
                          const AppBarAuthentication().preferredSize.height -
                          queryData.padding.top,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: KSize.getProportionateScreenHeight(30)),
                          title(context),
                          SizedBox(height: KSize.getProportionateScreenHeight(20)),
                          text(context),
                          SizedBox(height: KSize.getProportionateScreenHeight(50)),
                          textFieldEmail(context),
                          const Spacer(),
                          buttonConfirm(context),
                          SizedBox(height: KSize.getProportionateScreenHeight(20)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
              },
            child: const CircularProgressIndicator(),
          ),

      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      KString.forgetPasswordTitle,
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
      KString.forgetPasswordText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 26
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(26)
                    : KSize.screenHeight > 400
                        ? KSize.getProportionateScreenWidth(24)
                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .036,
          ),
    );
  }

  Widget textFieldEmail(BuildContext context) {
    return SizedBox(
      height: KSize.getProportionateScreenHeight(70),
      child: TextFieldWidget(
        formKey: AuthenticationCubit.get(context).emailFormKeyForgetPassword,
        enumTextField: EnumTextField.email,
        controller:
            AuthenticationCubit.get(context).emailEditingControllerForgetPassword,
      ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonConfirm(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if ((current is OnLoadingForgetPasswordState ||
            current is OnForgetPasswordErrorState ||
            current is OnForgetPasswordSuccessState||
            current is OnCatchErrorState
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
        } else if (state is OnCatchErrorState) {
          KConstant.navigateToNextScreen(context, const ErrorScreen());
          ///TO-DO
        }
      },
      builder: (context, state) {
        return Center(
          child: Button(
              state: state is OnLoadingForgetPasswordState
                  ? "OnLoadingState"
                  : "notOnLoadingState",
              child: const Text(
                KString.textConfirm,
              ),
              onPressed: () {
                if (connected!) {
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
                  KConstant.toast(KString.errorToast);
                }
              }),
        );
      },
    );
  }
}
