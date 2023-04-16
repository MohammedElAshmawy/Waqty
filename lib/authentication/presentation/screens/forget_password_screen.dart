import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/Authentication/presentation/Widgets/text_field.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/appBar_authentication.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);

    return Scaffold(
        appBar: AppBarAuthentication(),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KConstant.expandedSizedBox(5),
              Title(context),
              KConstant.expandedSizedBox(2),
              text(context),
              KConstant.expandedSizedBox(6),
              TextFieldEmail(context),
              KConstant.expandedSizedBox(40),
              ButtonConfirm(context),
              KConstant.expandedSizedBox(3),
            ],
          ),
        ));
  }

  TextFieldWidget TextFieldEmail(BuildContext context) {
    return TextFieldWidget(
      formKey: AuthenticationCubit.get(context).emailFormKeyForgetPassword,
      enumTextField: EnumTextField.email,
      controller:
          AuthenticationCubit.get(context).emailEditingControllerForgetPassword,
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> ButtonConfirm(
      BuildContext context) {

    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if ((current is OnLoadingForgetPasswordState ||
            current is OnForgetPasswordErrorState ||
            current is OnForgetPasswordSuccessState)) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnForgetPasswordErrorState) {
          KConstant.toast(state.errorMessage);
        } else if (state is OnForgetPasswordSuccessState) {
          String name = state.name.split(" ")[0];
          String email = state.email;

          ///
          KConstant.navigateReplacementToNextScreen(
              context,
              VerificationScreen(
                code: state.code,
                name: name,
                email: email,
                register: false,
              ));
        } else if (state is OnCatchErrorState) {
          // KConstant.navigateToNextScreen(context, ِ());
          ///TO-DO
        }
      },
      builder: (context, state) {
        print("Button forget password ");
        return Center(
          child: Button(
              state: state is OnLoadingForgetPasswordState
                  ? "OnLoadingState"
                  : "notOnLoadingState",
              child: Text(
                KString.textConfirm,
              ),
              onPressed: () {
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
              }),
        );
      },
    );
  }

  Text Title(BuildContext context) {
    return Text(
      KString.forgetPasswordTitle,
      style: Theme.of(context).textTheme.subtitle1!,
    );
  }

  Text text(BuildContext context) {
    return Text(
      KString.forgetPasswordText,
      style: Theme.of(context).textTheme.subtitle2!,
    );
  }
}
