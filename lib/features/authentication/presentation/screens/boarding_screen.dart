import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'register_screen.dart';
import 'sign_in_screen.dart';

class BoardingScreen extends StatelessWidget {
  const BoardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: Center(
        child: Column(
          children: [
            const Expanded(
                flex: 5,
                child: SizedBox()),
            image(),
            const Expanded(
                flex: 3,
                child: SizedBox()),
            title(context),
            const Expanded(
                flex: 1,
                child: SizedBox()),
            text(context),
            const Expanded(
                flex: 3,
                child: SizedBox()),
            registerOrSignIn(context),
            const Expanded(
                flex: 1,
                child: SizedBox()),
            searchNow(context),
            const Expanded(
                flex: 2,
                child: SizedBox()),

          ],
        ),
      ),
    );
  }

  Widget image() {
    return Expanded(
      flex: 14,
      child: SvgPicture.asset(
        ImageAsset.boardingImage,
        fit: BoxFit.fitWidth,
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      AppStrings.textTitleBoarding,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontSize: MediaQueryValues(context).height>500?36.sp:25.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Widget text(BuildContext context) {
    return Text(
      AppStrings.textForBoarding,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: MediaQueryValues(context).height>500?14.sp:10.sp,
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
      padding: EdgeInsets.only(
          left: MediaQueryValues(context).width > 400
              ? 120.w
              : 240.w / 2.2
      ),
      width: MediaQueryValues(context).width  > 400
          ? 266.w
          : 240.w,
      height: MediaQueryValues(context).height > 600
          ? 50.h
          : MediaQueryValues(context).height * .08,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: KColors.greenColor.withOpacity(.40),
      ),
      child: signInTextOnButton(context),
    );
  }

  TextButton signInTextOnButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        AuthenticationCubit.get(context).clearTextController();
        KConstant.navigateToNextScreen(context,  SignInScreen());
      },
      child: Text(
        AppStrings.textSignIn,
        textAlign: TextAlign.right,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: MediaQueryValues(context).height>500?14.sp:8.sp,
              color: KColors.blackColorMediumSize,
            ),
      ),
    );
  }

  Container registerButton(BuildContext context) {
    return Container(
      width: MediaQueryValues(context).width > 400 ? 133.w : 120.w,
      height: MediaQueryValues(context).height > 600
          ? 50.h
          : MediaQueryValues(context).height * .08,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: KColors.greenColor,
      ),
      child: registerTextOnButton(context),
    );
  }

  TextButton registerTextOnButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        AuthenticationCubit.get(context).clearTextController();
        KConstant.navigateToNextScreen(context, RegisterScreen());
      },
      child: Text(
        AppStrings.textRegister,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: MediaQueryValues(context).height>500?14.sp:8.sp,
              color: KColors.blackColorMediumSize,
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



  TextSpan baseTextSpan(BuildContext context) {
    return TextSpan(
      text: AppStrings.textStartSearch,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            color: KColors.startColorBlack,
            fontSize: 14.sp,
          ),
    );
  }

  TextSpan textSpan(BuildContext context) {
    return TextSpan(
      text: AppStrings.textSearchNow,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 14.sp,
        color: KColors.greenColor,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () {
          ///
          // KConstant.navigateToNextScreen(context, BottomNavigationScreen());
        },
    );
  }
}
