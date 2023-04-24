import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/Settings/presentation/screens/account_info_screen.dart';
import 'package:wqty/Settings/presentation/screens/feedback_screen.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

class settingsScreen extends StatelessWidget {
  const settingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: settingAppbar(context),
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appRelatedText(context),
            KConstant.expandedSizedBox(1),
            messageUsRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            allReviewsRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            giveUsFeedbackRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            inviteFriendsRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            writeReviewRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            otherSettingsText(context),
            KConstant.expandedSizedBox(1),
            accountInfoRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            changePasswordRow(context),
            separator(context),
            KConstant.expandedSizedBox(1),
            logOutText(context),
            KConstant.expandedSizedBox(40),
          ],
        ),
      ),
    );
  }
}

AppBar settingAppbar(BuildContext context) {
  return AppBar(
    elevation: 0.0,
    backgroundColor: KColors.backgroundColor,
    title: Center(
      child: Text(
        KString.settings,
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
  );
}

Text appRelatedText (BuildContext context){
  return Text(KString.appRelated,
  style: GoogleFonts.ibmPlexSansKr().copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: KColors.greyColorWithNotOpacityThink
   ),
  );
}

Row messageUsRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.messageUs,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
      Spacer(),
      IconButton(
        onPressed: (){
          /// navigate to message us page
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

Row allReviewsRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.allReviews,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
       Spacer(),
       IconButton(
        onPressed: (){
          /// navigate to all reviews page
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

Row giveUsFeedbackRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.giveUsFeedback,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
      Spacer(),
      IconButton(
        onPressed: (){
          KConstant.navigateToNextScreen(context, feedbackScreen());
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

Row inviteFriendsRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.inviteFriends,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
      Spacer(),
       IconButton(
        onPressed: (){
          /// navigate to invite page
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

Row writeReviewRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.writeReview,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
      Spacer(),
       IconButton(
        onPressed: (){
          /// navigate to write review page
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

Text otherSettingsText (BuildContext context){
  return Text(
    KString.otherSettings,
    style: GoogleFonts.ibmPlexSansKr().copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: KColors.greyColorWithNotOpacityThink
    ),
  );
}

Row accountInfoRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.accountInfo,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
      Spacer(),
       IconButton(
        onPressed: (){
          KConstant.navigateToNextScreen(context, accountInfoScreen());
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

Row changePasswordRow (BuildContext context){
  return Row(
    children: [
      Text(
        KString.changePassword,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.babyDarkColor),
      ),
      Spacer(),
        IconButton(
        onPressed: (){
          /// navigate to change password screen
        },
        icon:  Icon(
          Icons.arrow_forward_ios_outlined,
          size: 15,
          color: KColors.arrowColor,
        ),
      ),
    ],
  );
}

TextButton logOutText (BuildContext context){
  return TextButton(
      onPressed: (){},
      child: Text(
        KString.logout,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.redColor
        ),
      ),
  );
}

Widget separator (BuildContext context){
  return Padding(
    padding: const EdgeInsets.only(right: 24.0),
    child: Container(
      height: 1,
      width: double.infinity,
      decoration: BoxDecoration(
        color: KColors.greyOfWhite,
        borderRadius: BorderRadius.circular(10)
      ),
    ),
  );
}