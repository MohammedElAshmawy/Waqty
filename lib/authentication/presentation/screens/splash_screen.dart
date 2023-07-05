import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:wqty/authentication/presentation/screens/boarding_screen.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/screens/bottom_navigation_screen.dart';
import '../../../core/theme/app_colors/app_colors_white_theme.dart';
import 'on_boarding_screen.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: SafeArea(
        child: AnimatedSplashScreen(
          duration: 900,
          splash: Image.asset(KString.splashImage),
          nextScreen:
          KConstant.getDataFromShared(key: "boarding") == null
              ? const OnBoardingScreen()
              : KConstant.getDataFromShared(key: "token") == null
                  ? const BoardingScreen()
                  : const BottomNavigationScreen(),

          splashTransition: SplashTransition.fadeTransition,
          pageTransitionType: PageTransitionType.fade,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
