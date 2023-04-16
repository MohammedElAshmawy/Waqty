import 'package:flutter/material.dart';
import 'package:wqty/authentication/presentation/Widgets/text_span_have_account.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import '../../../core/utils/app_strings.dart';
import 'register_screen.dart';
import 'sign_in_screen.dart';

class Boarding extends StatelessWidget {
  const Boarding({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.whiteColor,
      body: Center(
        child: Column(
          children: [
            imageExpanded(),
            titleExpanded(context),
            textExpanded(context),
            stackExpandedForRegisterAndSignIn(context),
            TextSpanHaveAccount(
              boarding:true,
              haveAccount: KString.textStartSearch,
              signInOrRegister: KString.textSearchNow,
              onPressed: (){
                // KConstant.navigateToNextScreen(context, BottomNavigationScreen());
              },
            ),
            KConstant.sizedBox(20),
          ],
        ),
      ),
    );
  }

  Expanded imageExpanded() {
    return Expanded(
      flex: 4,
      child: Image.asset(
        KString.boardingImage,
      ),
    );
  }

  Expanded titleExpanded(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Text(
        KString.textTitleBoarding,
        maxLines: 2,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headline2!.copyWith(
          fontSize: 36,

          ///TO-DO
          //KSize.getProportionateScreenHeight(40)
        ),
      ),
    );
  }

  Expanded textExpanded(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Text(
        KString.textForBoarding,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headline1!.copyWith(
          fontSize: 14,
          color: KColors.greyColorWithNotOpacityThink,
        ),
      ),
    );
  }

  Expanded stackExpandedForRegisterAndSignIn(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Stack(
        alignment: AlignmentDirectional.topStart,
        children: [
          signInButton(context),
          registerButton(context),
        ],
      ),
    );
  }

  Container signInButton(BuildContext context) {
    return Container(
      width: 238,
      height: 50,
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
        KConstant.navigateToNextScreen(context, SignInScreen());
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 120.0),
        child: Text(
          KString.textSignIn,
          textAlign: TextAlign.right,
          style: Theme.of(context).textTheme.headline3!.copyWith(
                fontSize: 14,
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
      ),
    );
  }

  Container registerButton(BuildContext context) {
    return Container(
      width: 133,
      height: 50,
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
        KConstant.navigateToNextScreen(context, RegisterScreen());
      },
      child: Text(
        KString.textRegister,
        style: Theme.of(context).textTheme.headline3!.copyWith(
              fontSize: 14,
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }
}
