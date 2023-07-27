import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:page_transition/page_transition.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/features/authentication/presentation/screens/boarding_screen.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/features/home/presentation/screens/bottom_navigation_screen.dart';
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
          splash: SvgPicture.asset(ImageAsset.splashImage),
          nextScreen:
          CacheHelper.getBoolDataFromShared(AppStrings.saveIsOnBoardingToShared) == null
              ? const OnBoardingScreen()
              : CacheHelper.getStringDataFromShared(AppStrings.saveTokenToShared) == null
                  ? const BoardingScreen()
                  : const BottomNavigationScreen(),
          splashTransition: SplashTransition.fadeTransition,
          pageTransitionType: PageTransitionType.fade,
          backgroundColor: KColors.whiteColor,
        ),
      ),
    );
  }
}
