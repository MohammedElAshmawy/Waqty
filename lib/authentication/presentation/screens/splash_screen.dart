import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:wqty/authentication/presentation/screens/boarding_screen.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../../../core/theme/app_colors/app_colors_white_theme.dart';
import 'on_boarding_screen.dart';


///To--Do
class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.whiteColor,
      body: SafeArea(
        child: AnimatedSplashScreen(
          duration: 900,
          splash: Image.asset('assets/Logo/splash.png'),
          ///
          nextScreen: OnBoardingScreen(),
          // nextScreen: !KConstant.getDataFromShared(key: "boarding")? const BoardingScreen():const OnBoardingScreen(),
          splashTransition: SplashTransition.fadeTransition,
          pageTransitionType: PageTransitionType.fade,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
