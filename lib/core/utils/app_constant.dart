import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/home/presentation/widgets/home_body.dart';
import 'package:wqty/nearby/presentation/screens/nearby_screen.dart';
import 'package:wqty/schedule/presentation/widgets/schedule_body.dart';

import '../../Authentication/presentation/Widgets/custom_on_boarding.dart';
import 'app_strings.dart';


enum EnumTextField{
    phone,
    password,
    firstName,
    lastName,
    email,
    stateCode,
  verifyCode,
  confirmPassword,
}
enum monthsOfYear {
  January,
  February,
  March,
  April,
  May,
  June,
  July,
  August,
  September,
  October,
  November,
  December,
}

class KConstant {


  static List OnBoardingList = const [
    CustomOnBoarding(
      title: KString.onBoarding1Title,
      image: KString.onBoarding1Image,
      description: KString.onBoarding1Description,
    ),
    CustomOnBoarding(
      title: KString.onBoarding2Title,
      image: KString.onBoarding2Image,
      description: KString.onBoarding2Description,
    ),
    CustomOnBoarding(
      title: KString.onBoarding3Title,
      image: KString.onBoarding3Image,
      description: KString.onBoarding3Description,
    ),
  ];

  static List bottomNavBarBodyList = const [
    HomeBody(),
    ScheduleBody(),
    NearbyScreen(),
    HomeBody(),
  ];

  static bool isFirstOnBoardScreen = true;
  static String? userToken ;
 static void navigateReplacementToNextScreen(context,Widget nextScreen) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }

 static void navigateToNextScreen(context,Widget nextScreen) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }
  static SizedBox sizedBox(double height){
    return  SizedBox(height: height,);
  }
  static Expanded expandedSizedBox(int flex ,{double height=0}){
   return Expanded(
     flex: flex,
     child:  SizedBox(
       height: height,
     ),
   );
  }
  /// To-Do
  /// toast Position
  static void toast(String message){
    return Toast.show(
        message,
        duration: 3,
        gravity:  Toast.bottom,
      backgroundColor: Colors.transparent,
      textStyle:  TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: KColors.toastColor),
    );
  }
  static Center circularProgressIndicator(Color color){
   return  Center(
      child: CircularProgressIndicator(
        color: color,
      ),
    );
  }
  static String monthName(int monthNumber) {

    return DateFormat('MMM').format(DateTime(DateTime.now().year, monthNumber));
  }




}
