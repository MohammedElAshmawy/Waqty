import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';
import 'package:wqty/home/presentation/widgets/review_design.dart';

class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({Key? key}) : super(key: key);
///To Do blocConsumer
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KColors.backgroundColor,
        surfaceTintColor: KColors.backgroundColor,
        shadowColor: KColors.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18.r,
            color: KColors.blackColor,
          ),
          onPressed: () {
            Navigator.of(context).pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h),
                  allReviewMethod(context),
                  SizedBox(height: 20.h),
                  reviewsWidget(context),
                  SizedBox(height: 50.h),
                ],
              ),
            ),
            reviewButtonWidget(context),
          ],
        ),
      ),

    );
  }
  Text allReviewMethod(BuildContext context) {
    return Text(
      KString.allReviewsText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 24.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> reviewsWidget(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetProviderDetailsSuccessState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) {
            return SizedBox(
              height: 20.h,
            );
          },
          itemBuilder: (context, index) {
            return ReviewDesign(
                details: true,
                review: HomeCubit.get(context).providerDetails.reviews![index]);
          },
          itemCount: HomeCubit.get(context).providerDetails.reviews!.length,
        );
      },
    );
  }

  Align reviewButtonWidget(BuildContext context) {
    return Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 30.h),
              child: ButtonHome(
                state: "",
                child: const Text(KString.allReviewsButtonAgoText),
                onPressed: () {
                  HomeCubit.get(context).clearReview();
                  KConstant.navigateToNextScreen(context, const WriteReviewScreen());
                },
              ),
            ),
    );
  }





}
