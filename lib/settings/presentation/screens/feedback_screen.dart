import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/Settings/presentation/controller/setting_Cubit.dart';
import 'package:wqty/Settings/presentation/controller/setting_States.dart';
import 'package:wqty/Settings/presentation/widgets/text_field.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

class feedbackScreen extends StatelessWidget {
  const feedbackScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>settingCubit(getIt(),getIt(),getIt()),
      child: BlocConsumer<settingCubit,settingStates>(
        listener: (context,state){},
        builder: (context,state){
          return Scaffold(
            appBar: feedbackAppBar(context),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  KConstant.expandedSizedBox(0,height: 44),
                  writeReviewTextField(context),
                  KConstant.expandedSizedBox(0,height: 30),
                  RatingBarFeedback(context),
                  KConstant.expandedSizedBox(9),
                  submitButton(context),
                  KConstant.expandedSizedBox(0,height: 20),
                  feedbackText(context),
                  KConstant.expandedSizedBox(1),
                ],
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
          size: 22,
          color: KColors.blackColor,
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.only(left: 22.0),
        child: Text(KString.giveUsFeedback,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: 16,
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
      itemPadding: EdgeInsets.symmetric(horizontal: 4),
      itemSize: 60,
      unratedColor: KColors.unratedStarColor,
      glowColor: KColors.greenColor,
    );
  }

  Container submitButton(BuildContext context){
    return Container(
      width: 310,
      height: 50,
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
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: KColors.blackColorWithNotOpacity
          ),
        ),
      ),
    );
  }

  Text feedbackText (BuildContext context){
    return Text(KString.feedbackText,
      textAlign: TextAlign.center,
      style:GoogleFonts.ibmPlexSansKr().copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: KColors.blackColorWithNotOpacity
      ),
    );
  }
}
