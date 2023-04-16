import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../../../core/utils/app_strings.dart';
import '../Widgets/appBar_authentication.dart';

class GenderScreen extends StatelessWidget {
  const GenderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);

    return Scaffold(
      appBar: AppBarAuthentication(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          KConstant.expandedSizedBox(7),
          Title(context),
          KConstant.expandedSizedBox(18),
          genderType(context),
          KConstant.expandedSizedBox(30),
          ButtonRegister(context),
          KConstant.expandedSizedBox(3),
        ],
      ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> ButtonRegister(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if ((current is OnLoadingGenderState ||
            current is OnGenderErrorState ||
            current is OnGenderSuccessState)) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) async {
        if (state is OnGenderErrorState) {
          KConstant.toast(state.errorMessage);
      }else if (state is OnGenderSuccessState) {
          String name = AuthenticationCubit.get(context).firstNameEditingControllerRegister.text;
          String email = AuthenticationCubit.get(context)
              .emailEditingControllerRegister
              .text;
          print(email);
          KConstant.navigateToNextScreen(
              context,
              ///TO-DO
              VerificationScreen(
                name:name,
                email: email,
                register: true,
              ));
        } else if (state is OnCatchErrorState) {
          // KConstant.navigateToNextScreen(context, ِ());
          ///TO-DO
        }
      },
      builder: (context, state) {
        print("gender buttom");
        return Button(
          state:
              state is OnLoadingGenderState ? "OnLoadingState" : "notOnLoadingState",
          child: Text(
            KString.textRegister,
          ),
          onPressed: () {
            if (AuthenticationCubit.get(context).gender == null) {
              return;
            }
            AuthenticationCubit.get(context).setGenderMaleOrFemale();
          },
        );
      },
    );
  }

  BlocBuilder<AuthenticationCubit, AuthenticationState> genderType(context) {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnSetGenderZeroOrOneState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        print("gender type");
        return Row(
          children: [
            KConstant.expandedSizedBox(5),
            Expanded(
              flex: 12,
              child: GestureDetector(
                onTap: () {
                  AuthenticationCubit.get(context).SetGenderZeroOrOne("1");
                  print(AuthenticationCubit.get(context).gender);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  decoration: BoxDecoration(
                    color: AuthenticationCubit.get(context).gender == "1"
                        ? KColors.genderMaleOrFemaleSelectColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 103,
                        width: 103,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(KString.maleGenderImage),
                            fit: BoxFit.fitWidth,
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                      KConstant.sizedBox(20),
                      text(context, KString.maleGender),
                    ],
                  ),
                ),
              ),
            ),
            KConstant.expandedSizedBox(4),
            Expanded(
              flex: 12,
              child: GestureDetector(
                onTap: () {
                  AuthenticationCubit.get(context).SetGenderZeroOrOne("0");
                  print(AuthenticationCubit.get(context).gender);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  decoration: BoxDecoration(
                    color: AuthenticationCubit.get(context).gender == "0"
                        ? KColors.genderMaleOrFemaleSelectColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 103,
                        width: 103,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(KString.femaleGenderImage),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                      KConstant.sizedBox(20),
                      text(context, KString.femaleGender),
                    ],
                  ),
                ),
              ),
            ),
            KConstant.expandedSizedBox(5),
          ],
        );
      },
    );
  }

  Text Title(BuildContext context) {
    return Text(
      KString.genderTitle,
      style: Theme.of(context).textTheme.subtitle1,
    );
  }

  Text text(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.subtitle1!.copyWith(
            fontSize: 20,
          ),
    );
  }
}
