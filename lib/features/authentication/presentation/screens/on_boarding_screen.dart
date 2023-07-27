import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/app_constant.dart';

import 'boarding_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            const Spacer(),
            Expanded(flex: 3, child: pageView(context)),
            SizedBox(
                height: MediaQueryValues(context).height > 600
                    ? 30.h
                    : MediaQueryValues(context).height > 250
                        ? 10.h
                        : 5.h),
            dotsIndicator(context),
            SizedBox(
                height: MediaQueryValues(context).height > 600
                    ? 30.h
                    : MediaQueryValues(context).height > 250
                        ? 10.h
                        : 0.h
            ),
            skipOrNextBoarding(context),
            SizedBox(
                height: MediaQueryValues(context).height > 600
                    ? 30.h
                    : MediaQueryValues(context).height > 250
                        ? 20.h
                        : 0.h),
          ],
        ),
      ),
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

  Widget dotsIndicator(BuildContext context) {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (current, previous) {
        if (current is OnPageChangedState || current is OnPageChangedLoadingState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        return DotsIndicator(
          mainAxisSize: MainAxisSize.min,
          dotsCount: KConstant.onBoardingList.length,
          position: AuthenticationCubit.get(context).currentPage.toDouble(),
          decorator: DotsDecorator(
            color: KColors.greyColorWithOpacity,
            activeColor: KColors.greenColor,
            size: Size.square(8.r),
            activeSize: Size.square(10.r),
            spacing: EdgeInsets.all(5.w),
          ),
        );
      },
    );
  }

  Widget skipOrNextBoarding(BuildContext context) {
    return SizedBox(
      height: 70.h,
      child: BlocBuilder<AuthenticationCubit, AuthenticationState>(
        buildWhen: (current, previous) {
          if (current is OnPageChangedState ||
              current is OnPageChangedLoadingState) {
            return true;
          } else {
            return false;
          }
        },
        builder: (context, state) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (AuthenticationCubit.get(context).currentPage != 2)
                skipFromPageView(context),
              const Spacer(),
              circularPercentIndicator(context),
            ],
          );
        },
      ),
    );
  }

  GestureDetector skipFromPageView(BuildContext context) {
    return GestureDetector(
      onTap: () {
        CacheHelper.setDataInShared(key: AppStrings.saveIsOnBoardingToShared, value: false);
        KConstant.navigateReplacementToNextScreen(
            context, const BoardingScreen());
      },
      child: Text(
        AppStrings.textSkipOnBoarding,
        style: Theme.of(context)
            .textTheme
            .displayMedium!
            .copyWith(fontSize: 16.sp, color: KColors.blackColorMediumSize),
      ),
    );
  }

  Widget circularPercentIndicator(BuildContext context) {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      
      builder: (context, state) {
        return GestureDetector(
          onTap: () => AuthenticationCubit.get(context)
              .nextPageViewOrNavigateToBoardingScreen(context),
          child: CircularPercentIndicator(
            radius: (MediaQueryValues(context).height < 250 ||
                MediaQueryValues(context).width < 100)
                ? 15.r
                : 35.r,
            animation: true,
            percent: AuthenticationCubit.get(context).getPercentPage(),
            center: Center(
              child: Icon(
                Icons.keyboard_arrow_right,
                size: (MediaQueryValues(context).height < 250 ||
                    MediaQueryValues(context).width < 100)
                    ? 15.r
                    : 35.r,
              ),
            ),
            backgroundColor: Colors.transparent,
            circularStrokeCap: CircularStrokeCap.round,
            progressColor: KColors.greenColor,
          ),
        );
      },
    );
  }
}
