import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/setting/presentation/controller/setting_states.dart';
import 'package:wqty/setting/presentation/widgets/button.dart';
import 'package:wqty/setting/presentation/controller/setting_cubit.dart';

import '../../../core/utils/app_size.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      appBar: feedbackAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 50.h,),
                  writeReviewTextField(context),
                  SizedBox(height: 30.h,),
                  ratingBarFeedback(context),
                ],
              ),
            ),
            submitButton(context),
            feedbackText(context),

          ],
        ),
      ),
    );
  }
  AppBar feedbackAppBar(BuildContext context){
    return AppBar(
      elevation: 0.0,
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(
          Icons.arrow_back_ios_outlined,
          size: 18.r,
          color: KColors.blackColor,
        ),
      ),
      title: Text(
        KString.giveUsFeedback,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget writeReviewTextField(BuildContext context){
    return TextFieldWidget(
      formKey: SettingCubit.get(context).writeReviewFromKey,
      controller: SettingCubit.get(context).writeReviewTextEditingController,
      enumTextField: EnumTextField.writeReview,
      isCircularBoarder: true,
    );
  }

  RatingBar ratingBarFeedback(BuildContext context) {
    return RatingBar.builder(
        initialRating: 0,
        minRating: 0,
        direction: Axis.horizontal,
        allowHalfRating: false,
        itemCount: 5,
        itemSize: 40.r,
        itemBuilder: (context, _) => const Icon(
              Icons.star,
              color: Colors.amber,
            ),
        itemPadding: EdgeInsets.symmetric(horizontal: 5.0.w),
        onRatingUpdate: (rating) {
          SettingCubit.get(context).changeRate(rating.toInt());
        });
  }

  Widget submitButton(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 90.h),
            child: ButtonSetting(
                state: "",
                // state: state is OnAddReviewLoadingState
                //     ? "OnLoadingState"
                //     : "notOnLoadingState",
                child: const Text(KString.submit),
                onPressed: () async {
                  //   if (!HomeCubit.get(context)
                  //       .writeReviewGlobalKey
                  //       .currentState!
                  //       .validate()) {
                  //     return;
                  //   }
                  //   FocusScope.of(context).unfocus();
                  //   HomeCubit.get(context)
                  //       .writeReviewGlobalKey
                  //       .currentState!
                  //       .save;
                  //   HomeCubit.get(context)
                  //       .addReview(HomeCubit.get(context).providerDetails.id);
                }),
          ),
        );
      },
    );
  }

  Widget feedbackText (BuildContext context){
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 30.h),
        child: Text(
          KString.feedbackText,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            color: KColors.blackColorWithNotOpacity,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
