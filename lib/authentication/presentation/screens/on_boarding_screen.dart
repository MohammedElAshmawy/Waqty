import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import 'boarding_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: KColors.backgroundColor,
      body:  BlocConsumer<AuthenticationCubit, AuthenticationState>(
            buildWhen: (current, previous) {
              if (current is OnPageChangedState &&
                  previous is OnPageChangedState) {
                return current.currentPage != previous.currentPage;
              } else {
                return false;
              }
            },
            listener: (context, state) {},
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Column(
                  children: [
                    const Spacer(),
                    Expanded(flex: 3, child: pageView(context)),
                    SizedBox(height: size.height * .013),
                    dotsIndicator(context),
                    SizedBox(
                      height: size.height * .03,
                    ),
                    skipOrNextBoarding(context),
                    SizedBox(height: size.height * .040),
                  ],
                ),
              );
            },
          )
    );
  }

  Widget pageView(BuildContext context) {
    return PageView.builder(
      controller: AuthenticationCubit.get(context).pageController,
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      onPageChanged: (i) => AuthenticationCubit.get(context).onPageChanged(i),
      itemCount: KConstant.onBoardingList.length,
      itemBuilder: (context, index) => KConstant.onBoardingList[index],
    );
  }

  DotsIndicator dotsIndicator(BuildContext context) {
    return DotsIndicator(
      mainAxisSize: MainAxisSize.min,
      dotsCount: KConstant.onBoardingList.length,
      position: AuthenticationCubit.get(context).currentPage.toDouble(),
      decorator: DotsDecorator(
        color: KColors.greyColorWithOpacity, // Inactive color
        activeColor: KColors.greenColor,
      ),
    );
  }

  Widget skipOrNextBoarding(BuildContext context) {
    return Row(
      children: [
        if (AuthenticationCubit.get(context).currentPage != 2)
          skipFromPageView(context),
        const Spacer(),
        circularPercentIndicator(context),
      ],
    );
  }

  GestureDetector skipFromPageView(BuildContext context) {
    return GestureDetector(
      ///
      onTap: () {
        KConstant.setDataInShared(key: "boarding", value: false);
        KConstant.navigateReplacementToNextScreen(context, const BoardingScreen());

      },
    child: Text(
        KString.textSkipOnBoarding,
        style: Theme.of(context).textTheme.displayMedium,
      ),
    );
  }

  GestureDetector circularPercentIndicator(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () => AuthenticationCubit.get(context)
          .nextPageViewOrNavigateToBoardingScreen(context),
      child: CircularPercentIndicator(
        radius: (size.height > 600)
            ? 40
            : (size.height > 500)
                ? 35
                : 30,
        animation: true,
        percent: AuthenticationCubit.get(context).getPercentPage(),
        center: Icon(
          Icons.keyboard_arrow_right,
          size: (size.height > 600)
              ? 40
              : (size.height > 500)
                  ? 35
                  : 30,
        ),
        backgroundColor: Colors.transparent,
        circularStrokeCap: CircularStrokeCap.round,
        progressColor: KColors.greenColor,
      ),
    );
  }
}
