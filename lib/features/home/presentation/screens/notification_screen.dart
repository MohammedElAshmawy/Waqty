import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: notificationAppBar(context),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 40.h,),
              todayRow(context),
              SizedBox(height: 10.h,),
              reminderNotificationContainer(context),
              SizedBox(height: 10.h,),
              setAppointmentContainer(context),
              SizedBox(height: 10.h,),
              cancelAppointmentContainer(context),
              SizedBox(height: 10.h,),
              yesterdayRow(context),
              SizedBox(height: 10.h),
              reminderNotificationContainer(context),
              SizedBox(height: 10.h,),
              setAppointmentContainer(context),
              SizedBox(height: 10.h,),
              cancelAppointmentContainer(context),
            ],
          ),
        ),
      ),
    );
  }

  AppBar notificationAppBar(BuildContext context){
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
      title: Text(AppStrings.notification,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16.sp,
           color: KColors.babyDarkColor,
        ),
      ),
      centerTitle: true,
    );
  }
  
  Widget todayRow(BuildContext context){
    return Row(
      children: [
        Text(
        AppStrings.today,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 20.sp,
          color: KColors.babyDarkColor,
        )
        ),
        const Spacer(),
        TextButton(
            onPressed: (){},
            child: Text(AppStrings.deleteAll,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 12.sp,
                  color: KColors.deleteAllRedColor,
              ),
            )
        )
      ],
    );
  }
  Widget yesterdayRow(BuildContext context){
    return Row(
      children: [
        Text(AppStrings.yesterday,
        style: GoogleFonts.ibmPlexSansKr().copyWith(
          fontSize: 18.sp,
          color: KColors.babyDarkColor,
          fontWeight: FontWeight.w700
        ),
        ),
        const Spacer(),
        TextButton(
            onPressed: (){},
            child: Text(AppStrings.deleteAll,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 12.sp,
                  color: KColors.deleteAllRedColor,
                  fontWeight: FontWeight.w400
              ),
            ))
      ],
    );
  }


  Widget reminderNotificationContainer(BuildContext context){
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color:KColors.greyOfWhite,
        borderRadius: BorderRadius.circular(10.r)
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 12.0,left: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(AppStrings.reminderImage),
                SizedBox(width: 8.w,),
                Text(AppStrings.reminderForAppointment,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                  color: KColors.babyDarkColor,
                  fontSize: 13.sp
                ),
                ),
              ],
            ),
            SizedBox(height: 6.h,),
            Text(AppStrings.youSetReminder,
            style: GoogleFonts.ibmPlexSansKr().copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize: 10.sp
            ),
            )
          ],
        ),
      ),
    );
  }

  Widget setAppointmentContainer(BuildContext context){
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color:KColors.greyOfWhite,
        borderRadius: BorderRadius.circular(10.r)
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 12.0,left: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(AppStrings.appointmentSetIcon),
                SizedBox(width: 8.w,),
                Text(AppStrings.appointmentSet,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                  color: KColors.babyDarkColor,
                  fontSize: 13.sp
                ),
                ),
              ],
            ),
            SizedBox(height: 6.h,),
            Text(AppStrings.youSetReminder,
            style: GoogleFonts.ibmPlexSansKr().copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize: 10.sp
            ),
            )
          ],
        ),
      ),
    );
  }

  Widget cancelAppointmentContainer(BuildContext context){
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color:KColors.greyOfWhite,
        borderRadius: BorderRadius.circular(10.r)
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 12.0,left: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(AppStrings.appointmentCancelIcon),
                SizedBox(width: 8.w,),
                Text(AppStrings.appointmentCancel,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                  color: KColors.babyDarkColor,
                  fontSize: 13.sp
                ),
                ),
              ],
            ),
            SizedBox(height: 6.h,),
            Text(AppStrings.youSetReminder,
            style: GoogleFonts.ibmPlexSansKr().copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize: 10.sp
            ),
            )
          ],
        ),
      ),
    );
  }

}
