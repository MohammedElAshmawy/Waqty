import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/Settings/presentation/controller/setting_Cubit.dart';
import 'package:wqty/Settings/presentation/controller/setting_States.dart';
import 'package:wqty/Settings/presentation/widgets/text_field.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

import '../../../core/utils/app_size.dart';

class feedbackScreen extends StatelessWidget {
  const feedbackScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData=MediaQuery.of(context);
    KSize().init(context);
    print(((KSize.screenWidth + KSize.screenHeight) / 2) * .07);
    return BlocProvider(
      create: (BuildContext context) =>settingCubit(getIt(), getIt(), getIt()),
      child: BlocConsumer<settingCubit,settingStates>(
        listener: (context,state){},
        builder: (context,state){
          return Scaffold(
            appBar: feedbackAppBar(context),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SingleChildScrollView(
                child: SizedBox(
                  height: queryData.size.height-feedbackAppBar(context).preferredSize.height-queryData.padding.top,
                  child: SizedBox(
                    height: 700.h,
                    child: Column(
                      children: [
                        SizedBox(height: 70.h,),
                        writeReviewTextField(context),
                        SizedBox(height: 30.h,),
                        RatingBarFeedback(context),
                        const Spacer(),
                        submitButton(context),
                        SizedBox(height: 20.h,),
                        feedbackText(context),
                        SizedBox(height: 20.h,),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },

      ),
    );
  }

  AppBar feedbackAppBar(BuildContext context){
    return AppBar(
      elevation: 0.0,
      backgroundColor: KColors.backgroundColor,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(
          Icons.arrow_back_ios_outlined,
          size: 22.sp,
          color: KColors.blackColor,
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.only(left: 22.0),
        child: Text(KString.giveUsFeedback,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500
          ),
        ),
      ),
    );
  }

  customTextField writeReviewTextField(BuildContext context){
    return customTextField(
      formKey: settingCubit.get(context).writeReviewFromKey,
      controller: settingCubit.get(context).writeReviewTextEditingController,
      writeReview: true,
      oldPassword: false,
      newPassword: false,
      confirmPassword: false,
    );
  }

  RatingBar RatingBarFeedback (BuildContext context){
    return RatingBar.builder(
      minRating: 0,
      itemBuilder: (context,_){
        return Icon(Icons.star,color: KColors.greenColor);
      },
      onRatingUpdate: (rating){},
      itemPadding: const EdgeInsets.symmetric(horizontal: 4),
      itemSize: 45.w,
      // ((KSize.screenWidth + KSize.screenHeight) / 2) * .07,
      unratedColor: KColors.unratedStarColor,
      glowColor: KColors.greenColor,
    );
  }



  Widget submitButton(BuildContext context){
    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
        return Container(
          width:double.infinity,
          height:50.h,
          child: ElevatedButton(
            onPressed: (){
              if(settingCubit.get(context).
              writeReviewFromKey.
              currentState!.validate());
              FocusScope.of(context).unfocus();
              settingCubit.get(context).writeReviewFromKey.currentState!.save();
            },
            child: Text(KString.submit,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: KColors.blackColorWithNotOpacity
              ),
            ),
          ),
        );
      },
    );
  }

  Text feedbackText (BuildContext context){
    return Text(KString.feedbackText,
      textAlign: TextAlign.center,
      style: Theme.of(context)
          .textTheme
          .headlineMedium!
          .copyWith(
        color: KColors.greyColorWithNotOpacityThink,
        fontSize: 12.sp,
      ),
    );
  }
}
