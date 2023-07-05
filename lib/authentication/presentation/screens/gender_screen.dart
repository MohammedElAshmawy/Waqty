import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Screens/register_screen.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';

import '../../../core/utils/app_strings.dart';
import '../Widgets/app_bar_authentication.dart';

class GenderScreen extends StatelessWidget {
   const GenderScreen({Key? key}) : super(key: key);
   @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    MediaQueryData queryData = MediaQuery.of(context);
    KSize().init(context);

    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal:24.w ),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: queryData.size.height*.07,
                  ),
                  title(context),
                  SizedBox(
                    height:  queryData.size.height*.11,
                  ),
                  genderType(context),
                  SizedBox(
                    height: queryData.size.height*.1,
                  ),
                ],
              ),

            ),
            buttonRegister(context),
          ],
        ),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      KString.genderTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: MediaQuery.of(context).size.height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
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
        return Row(
          children: [
            SizedBox(
              width: KSize.getProportionateScreenWidth(30),
            ),
            Expanded(
              flex: 12,
              child: GestureDetector(
                onTap: () {
                  AuthenticationCubit.get(context).setGenderZeroOrOne("1");
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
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
                        height: (KSize.screenWidth > 400 &&
                                KSize.screenHeight > 550)
                            ? 103
                            : KSize.screenWidth > 400
                                ? KSize.getProportionateScreenHeight(150)
                                : KSize.screenHeight > 400
                                    ? KSize.getProportionateScreenWidth(90)
                                    : ((KSize.screenWidth +
                                                KSize.screenHeight) /
                                            2) *
                                        .17,
                        width: (KSize.screenWidth > 400 &&
                                KSize.screenHeight > 550)
                            ? 103
                            : KSize.screenWidth > 400
                                ? KSize.getProportionateScreenHeight(150)
                                : KSize.screenHeight > 400
                                    ? KSize.getProportionateScreenWidth(90)
                                    : ((KSize.screenWidth +
                                                KSize.screenHeight) /
                                            2) *
                                        .17,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(KString.maleGenderImage),
                            fit: BoxFit.fitWidth,
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(
                        height: KSize.getProportionateScreenHeight(50),
                      ),
                      FittedBox(child: text(context, KString.maleGender)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: KSize.getProportionateScreenWidth(30),
            ),
            Expanded(
              flex: 12,
              child: GestureDetector(
                onTap: () {
                  AuthenticationCubit.get(context).setGenderZeroOrOne("0");
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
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
                        height: (KSize.screenWidth > 400 &&
                                KSize.screenHeight > 550)
                            ? 103
                            : KSize.screenWidth > 400
                                ? KSize.getProportionateScreenHeight(150)
                                : KSize.screenHeight > 400
                                    ? KSize.getProportionateScreenWidth(90)
                                    : ((KSize.screenWidth +
                                                KSize.screenHeight) /
                                            2) *
                                        .17,
                        width: (KSize.screenWidth > 400 &&
                                KSize.screenHeight > 550)
                            ? 103
                            : KSize.screenWidth > 400
                                ? KSize.getProportionateScreenHeight(150)
                                : KSize.screenHeight > 400
                                    ? KSize.getProportionateScreenWidth(90)
                                    : ((KSize.screenWidth +
                                                KSize.screenHeight) /
                                            2) *
                                        .17,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(KString.femaleGenderImage),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: KSize.getProportionateScreenHeight(50),
                      ),
                      FittedBox(child: text(context, KString.femaleGender)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: KSize.getProportionateScreenWidth(30),
            ),
          ],
        );
      },
    );
  }

   Text text(BuildContext context, String txt) {
     return Text(
       txt,
       style: Theme.of(context).textTheme.displayMedium!.copyWith(
         color: KColors.blackColorWithNotOpacity,
         fontSize: MediaQuery.of(context).size.height > 500 ? 20.sp : 15.sp,
       ),
     );
   }

  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonRegister(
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
        ///
        if (state is OnGenderErrorState) {
          KConstant.navigateReplacementToNextScreen(
              context,
              RegisterScreen());
        } else if (state is OnGenderSuccessState) {
          AuthenticationCubit.get(context).startTimer();
          KConstant.navigateReplacementToNextScreen(
              context,
              VerificationScreen(
                name: AuthenticationCubit.get(context)
                    .firstNameEditingControllerRegister
                    .text,
                email: AuthenticationCubit.get(context)
                    .emailEditingControllerRegister
                    .text,
                register: true,
              ));
        } else if (state is OnCatchErrorState) {
          KConstant.navigateToNextScreen(context,const ErrorScreen());
          ///TO-DO
        }
      },
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom:MediaQuery.of(context).size.height*.03),
            child: Button(
              state: state is OnLoadingGenderState
                  ? "OnLoadingState"
                  : "notOnLoadingState",
              child: const Text(
                KString.textRegister,
              ),
              onPressed: () {
                // if (connected!) {
                  if (AuthenticationCubit.get(context).gender == null) {
                    KConstant.toast(KString.genderChoose);
                    return;
                  }
                  AuthenticationCubit.get(context).setGenderMaleOrFemale();
                // } else {
                //   KConstant.toast(KString.errorToast);
                // }
              },
            ),
          ),
        );
      },
    );
  }
}
