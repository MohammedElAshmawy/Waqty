import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/features/home/presentation/widgets/button.dart';
import 'package:wqty/features/home/presentation/widgets/empty_app_bar.dart';
import 'package:wqty/features/home/presentation/widgets/review_design.dart';

class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const EmptyAppBar(title: null,),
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
                  SizedBox(height: 120.h),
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
      AppStrings.allReviewsText,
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
                child: const Text(AppStrings.allReviewsButtonAgoText),
                onPressed: () {
                  HomeCubit.get(context).clearReview();
                  KConstant.navigateToNextScreen(context, const WriteReviewScreen());
                },
              ),
            ),
    );
  }

}
