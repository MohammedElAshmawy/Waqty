import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import '../../../core/utils/app_strings.dart';
import 'register_screen.dart';
import 'sign_in_screen.dart';

class BoardingScreen extends StatelessWidget {
  const BoardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.whiteColor,
      body: Center(
        child: Column(
          children: [
            const Expanded(child: SizedBox()),
            image(),
            const Expanded(child: SizedBox()),
            title(context),
            SizedBox(
              height: KSize.getProportionateScreenHeight(20),
            ),
            text(context),
            const Expanded(child: SizedBox()),
            registerOrSignIn(context),
            SizedBox(
              height: KSize.getProportionateScreenHeight(25),
            ),
            searchNow(context),
            SizedBox(
              height: KSize.getProportionateScreenHeight(35),
            ),
          ],
        ),
      ),
    );
  }

  Widget image() {
    return Expanded(
      flex: 4,
      child: Image.asset(
        KString.boardingImage,
        fit: BoxFit.fitWidth,
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      KString.textTitleBoarding,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 40
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(40)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .06,
          ),
    );
  }

  Widget text(BuildContext context) {
    return Text(
      KString.textForBoarding,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displaySmall!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 20
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(17)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
            color: KColors.greyColorWithNotOpacityThink,
          ),
    );
  }

  Widget registerOrSignIn(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.topStart,
      children: [
        signInButton(context),
        registerButton(context),
      ],
    );
  }

  Container signInButton(BuildContext context) {
    return Container(
      width: KSize.screenWidth > 400
          ? 266
          : KSize.getProportionateScreenWidth(240),
      height: KSize.screenHeight > 550
          ? 50
          : KSize.getProportionateScreenHeight(50),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: KColors.greenColorWithOpacity,
      ),
      child: signInTextOnButton(context),
    );
  }

  TextButton signInTextOnButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        AuthenticationCubit.get(context).clearTextController();
        KConstant.navigateToNextScreen(context, const SignInScreen());
      },
      child: Padding(
        padding: EdgeInsets.only(
            left: KSize.screenWidth > 400
                ? 120
                : KSize.getProportionateScreenWidth(240) / 2.2),
        child: Text(
          KString.textSignIn,
          textAlign: TextAlign.right,
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                    ? 14:
                KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(25)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
      ),
    );
  }

  Container registerButton(BuildContext context) {
    return Container(
      width: KSize.screenWidth > 400
          ? 133
          : KSize.getProportionateScreenWidth(120),
      height: KSize.screenHeight > 550
          ? 50
          : KSize.getProportionateScreenHeight(50),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: KColors.greenColor,
      ),
      child: registerTextOnButton(context),
    );
  }

  TextButton registerTextOnButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        AuthenticationCubit.get(context).clearTextController();
        KConstant.navigateToNextScreen(context, const RegisterScreen());
      },
      child: Text(
        KString.textRegister,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                  ? 14:
              KSize.screenWidth > 400
                  ? KSize.getProportionateScreenHeight(25)
                  : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  Widget searchNow(context) {
    return RichText(
      text: TextSpan(children: [
        baseTextSpan(context),
        textSpan(context),
      ]),
    );
  }

  TextSpan textSpan(BuildContext context) {
    return TextSpan(
      text: KString.textSearchNow,
      style: Theme.of(context).textTheme.displaySmall!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 14:
            KSize.screenWidth > 400
                ? KSize.getProportionateScreenHeight(25)
                : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
            color: KColors.greenColor,
          ),
      recognizer: TapGestureRecognizer()
        ..onTap = () {
          // KConstant.navigateToNextScreen(context, BottomNavigationScreen());
        },
    );
  }

  TextSpan baseTextSpan(BuildContext context) {
    return TextSpan(
      text: KString.textStartSearch,
      style: Theme.of(context).textTheme.displaySmall!.copyWith(
        color: KColors.startColorBlack,
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 14:
            KSize.screenWidth > 400
                ? KSize.getProportionateScreenHeight(25)
                : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
          ),
    );
  }
}
