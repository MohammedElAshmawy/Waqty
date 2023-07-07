import 'package:awesome_bottom_bar/widgets/inspired/inspired.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("hello"),
      ),
      body: Container(
        child: buildNoUpComingAppointment(context),
      ),

    );
  }
  Widget buildNoUpComingAppointment(BuildContext context) {
    return Container(
      height: 90.h,
      padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h,),
      decoration: BoxDecoration(
        color: KColors.blackColorWithNotOpacity,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          dateWidget(context),
          SizedBox(width: 15.w,),
          dataOfAppointmentNotFound(context),
        ],
      ),
    );
  }

  Container dateWidget(BuildContext context) {
    return Container(
      height: 70.h,
      width: 50.w,
      padding: EdgeInsets.all(5.r),
      decoration: BoxDecoration(
        color: KColors.greenColor,
        borderRadius: BorderRadius.circular(8.r),),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          dayDateWidget(context),
          numberOfDateWidget(context),
          monthDateWidget(context),
        ],
      ),
    );
  }

  FittedBox dayDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        "${DateTime.now().weekday}",
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 10.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
    );
  }

  FittedBox numberOfDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        "${DateTime.now().day}",
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          fontSize: 16.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
    );
  }

  FittedBox monthDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
          "${DateTime.now().month}",
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          fontSize: 12.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
    );
  }

  Container dataOfAppointmentNotFound(BuildContext context) {
    return Container(
      ///
      width: 110.w,
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          noUpcomingAppointment(context),
          SizedBox(height: 3.h),
          providerMajorWidget(context),
        ],
      ),
    );
  }

  Text noUpcomingAppointment(BuildContext context) {
    return Text(
      "No Upcoming appointment",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 15.sp,
        color: KColors.whiteColor,
      ),
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
      "make one now !",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 8.sp,
        color: KColors.whiteThinkColor,
      ),
    );
  }


}