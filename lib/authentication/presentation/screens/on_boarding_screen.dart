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
    return Scaffold(
      backgroundColor: KColors.whiteColor,
      body: BlocConsumer<AuthenticationCubit, AuthenticationState>(
        buildWhen: (current , previous){
         if( current is OnPageChangedState && previous is OnPageChangedState){
           return current.currentPage != previous.currentPage ;
         }else {
           return false;
         }
        },
        listener: (context, state) {},
        builder: (context, state) {
          return Column(
            children: [
              KConstant.expandedSizedBox(1),
              pageViewExpanded(context),
              dotsIndicatorExpanded(context),
              expandedRow(context),
            ],
          );
        },
      ),
    );
  }

  Expanded pageViewExpanded(BuildContext context) {
    return Expanded(
      flex: 5,
      child: Container(
        child: PageView.builder(
          controller: AuthenticationCubit.get(context).pageController,
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          onPageChanged: (i) => AuthenticationCubit.get(context).OnPageChanged(i),
          itemCount: KConstant.OnBoardingList.length,
          itemBuilder: (context, index) => KConstant.OnBoardingList[index],
        ),
      ),
    );
  }

  Expanded dotsIndicatorExpanded(BuildContext context) {
    return Expanded(
      flex: 1,
      child: DotsIndicator(
        mainAxisSize: MainAxisSize.min,
        dotsCount: KConstant.OnBoardingList.length,
        position: AuthenticationCubit.get(context).currentPage.toDouble(),
        decorator: DotsDecorator(
          color: KColors.greyColorWithOpacity, // Inactive color
          activeColor: KColors.greenColor,
        ),
      ),
    );
  }

  Expanded expandedRow(BuildContext context) {
    return Expanded(
                flex: 1,
                child: Row(
                  children: [
                    KConstant.expandedSizedBox(1),
                    if (AuthenticationCubit.get(context).currentPage != 2)
                      skipFromPageView(context),
                    AuthenticationCubit.get(context).currentPage != 2
                        ? KConstant.expandedSizedBox(7)
                        : KConstant.expandedSizedBox(8),
                    expandedCircularPercentIndicator(context),
                    KConstant.expandedSizedBox(1),
                  ],
                ),
              );
  }

  GestureDetector skipFromPageView(BuildContext context) {
    return GestureDetector(
      onTap: () => KConstant.navigateToNextScreen(context, Boarding()),
      child: Text(
        KString.textSkipOnBoarding,
        style: Theme.of(context).textTheme.headline3,
      ),
    );
  }

  Expanded expandedCircularPercentIndicator(BuildContext context) {
    return Expanded(
      flex: 2,
      child: GestureDetector(
        onTap: () => AuthenticationCubit.get(context)
            .NextPageViewOrNavigateToBoardingScreen(context),
        child: CircularPercentIndicator(
          radius: 40.0,
          lineWidth: 6.0,
          animation: true,
          percent: AuthenticationCubit.get(context).getPercentPage(),
          center: Icon(
            Icons.keyboard_arrow_right,
          ),
          backgroundColor: Colors.transparent,
          circularStrokeCap: CircularStrokeCap.round,
          progressColor: KColors.greenColor,
        ),
      ),
    );
  }

}
