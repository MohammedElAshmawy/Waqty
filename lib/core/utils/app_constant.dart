
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/home/presentation/screens/home_screen.dart';
import 'package:wqty/nearby/presentation/screens/nearby_screen.dart';
import 'package:wqty/schedule/presentation/widgets/schedule_body.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Authentication/presentation/Widgets/custom_on_boarding.dart';
import 'app_strings.dart';


enum EnumTextField {
  name,
  phone,
  password,
  firstName,
  lastName,
  email,
  stateCode,
  verifyCode,
  confirmPassword,
  writeReview,
  age,
}
// enum monthsOfYear {
//   January,
//   February,
//   March,
//   April,
//   May,
//   June,
//   July,
//   August,
//   September,
//   October,
//   November,
//   December,
// }

class KConstant {
  static List onBoardingList = const [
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
  static String userName = getDataFromShared(key: "name");

  static String getTimeOfDay() {
    if (DateTime.now().hour >= 3 && DateTime.now().hour < 12) {
      return "morning";
    } else if (DateTime.now().hour >= 12 && DateTime.now().hour < 18) {
      return "afternoon";
    } else {
      return "evening";
    }
  }

  static Color getColorOfWaitingTime(int time) {
    if (time>0 && time <= 20) {
      return KColors.greenColor ;
    } else if (time>20 && time <= 40) {
      return KColors.yellowColor;
    } else {
      return KColors.redColor;
    }
  }
  static void openGoogleMaps(double latitude, double longitude) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    try{
      if (await canLaunchUrl(Uri.parse(url))) {
        ///
        await launchUrl(Uri.parse(url),mode: LaunchMode.inAppWebView);
      } else {
        throw 'Could not open Google Maps';
      }
    }catch(error){
      print(error);
    }

  }

  static String getDaysOrMonthsLeft(String date) {
    int daysLeft = DateTime.now().difference(DateTime.parse(date)).inDays;
    if (daysLeft == 0) {
      return KString.allReviewsTodayText;
    } else if (daysLeft <= 30) {
      return "$daysLeft${KString.allReviewsDaysAgoText}";
    } else {
      return '${daysLeft ~/ 30} months left';
    }
  }

  static List bottomNavBarBodyList = const [
    HomeBodyScreen(),
    ScheduleBody(),
    NearbyScreen(),
    HomeBodyScreen(),
  ];

  static bool isFirstOnBoardScreen = true;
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
      backgroundColor: KColors.categoriesColor,
      textStyle: TextStyle(
          fontWeight: FontWeight.w500,
          color: KColors.toastColor,
      ),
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

  static Future<bool> setDataInShared(
      {required String key, required dynamic value}) async {
    if (value is int) {
      return getIt.getAsync<SharedPreferences>().then((data) {
        return data.setInt(key,value);
      });
    }
    if (value is String) {
      return getIt.getAsync<SharedPreferences>().then((data) {
        return data.setString(key,value);
      });    }
    if (value is bool) {
      return getIt.getAsync<SharedPreferences>().then((data) {
        return data.setBool(key,value);
      });    }
    return getIt.getAsync<SharedPreferences>().then((data) {
      return data.setDouble(key,value);
    });  }

  static dynamic getDataFromShared({required String key}){
    return getIt<SharedPreferences>().get(key);
  }
}

/*shared
* taken
* name
* boarding
* */
