import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/widgets/error_widget.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/features/setting/presentation/controller/setting_states.dart';
import 'package:wqty/features/setting/presentation/screens/feedback_screen.dart';
import 'package:wqty/features/setting/presentation/widgets/button.dart';
import 'package:wqty/features/setting/presentation/widgets/review_app_design.dart';
import 'package:wqty/features/setting/presentation/widgets/setting_text_app_bar.dart';

class AppReviewsScreen extends StatelessWidget {
  const AppReviewsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const SettingTextAppBar(title: null,),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: BlocConsumer<SettingCubit, SettingStates>(
          buildWhen: (previous, current) {
            if (current is GetReviewDataLoadingState ||
                current is GetReviewDataErrorState ||
                current is GetReviewDataSuccessState ||
                current is GetReviewDataOnCatchErrorState) {
              return true;
            } else {
              return false;
            }
          },
          listener: (context, state) {},
          builder: (context, state) {
            return state is GetReviewDataLoadingState
            ? Center(
              child: CircularProgressIndicator(
                color: KColors.blackColorWithNotOpacity,
              ),
            ):
            state is GetReviewDataSuccessState?
              Stack(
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
            ):
            const ErrorShape();
          },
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

  Widget reviewsWidget(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) {
        return SizedBox(
          height: 20.h,
        );
      },
      itemBuilder: (context, index) {
        return ReviewAppDesign(
            details: true,
            review: SettingCubit.get(context).reviewsData!.data.reviews[index]);
      },
      itemCount: SettingCubit.get(context).reviewsData!.data.reviews.length,
    );
  }

  Align reviewButtonWidget(BuildContext context) {
    return Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 30.h),
              child: ButtonSetting(
                state: "",
                child: const Text(AppStrings.allReviewsButtonAgoText),
                onPressed: () {
                  SettingCubit.get(context).clearFeedBack();
                  KConstant.navigateToNextScreen(context, const FeedbackScreen());
                },
              ),
            ),
    );
  }

}
