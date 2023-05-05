import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';

import '../../../core/utils/app_strings.dart';
import '../Widgets/appBar_authentication.dart';

class GenderScreen extends StatelessWidget {
  const GenderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    KSize().init(context);

    return Scaffold(
      appBar: AppBarAuthentication(),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: KSize.getProportionateScreenWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: KSize.getProportionateScreenHeight(70),),
            title(context),
            SizedBox(height: KSize.getProportionateScreenHeight(90),),
            genderType(context),
            const Spacer(),
            buttonRegister(context),
            SizedBox(height: KSize.getProportionateScreenHeight(30),),
          ],
        ),
      ),
    );
  }
  Text title(BuildContext context) {
    return Text(
      KString.genderTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
            ? 26
            : KSize.screenWidth > 400
            ? KSize.getProportionateScreenHeight(26)
            : ((KSize.screenWidth + KSize.screenHeight) / 2) * .05,
      ),
    );
  }

  Text text(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.displayMedium!.copyWith(
        color: KColors.blackColorWithNotOpacity,
        fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
            ? 20
            : KSize.screenWidth > 400
            ? KSize.getProportionateScreenHeight(20)
            : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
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
            SizedBox(width: KSize.getProportionateScreenWidth(30),),
            Expanded(
              flex: 12,
              child: GestureDetector(
                onTap: () {
                  AuthenticationCubit.get(context).setGenderZeroOrOne("1");
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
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
                      SizedBox(height: KSize.getProportionateScreenHeight(50),),
                      FittedBox(child: text(context, KString.maleGender)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: KSize.getProportionateScreenWidth(30),),
            Expanded(
              flex: 12,
              child: GestureDetector(
                onTap: () {
                  AuthenticationCubit.get(context).setGenderZeroOrOne("0");
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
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
                        decoration:const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(KString.femaleGenderImage),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                      SizedBox(height: KSize.getProportionateScreenHeight(50),),
                      FittedBox(child: text(context, KString.femaleGender)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: KSize.getProportionateScreenWidth(30),),
          ],
        );
      },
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
          // KConstant.toast(state.errorMessage);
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
        return Center(
          child: Button(
            state:
                state is OnLoadingGenderState ? "OnLoadingState" : "notOnLoadingState",
            child:const Text(
              KString.textRegister,
            ),
            onPressed: () {
              if (AuthenticationCubit.get(context).gender == null) {
                return;
              }
              AuthenticationCubit.get(context).setGenderMaleOrFemale();
            },
          ),
        );
      },
    );
  }




}
