
import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/home/presentation/screens/home_screen_body.dart';
import 'package:wqty/home/presentation/widgets/home_app_bar.dart';
import 'package:wqty/nearby/presentation/screens/nearby_screen_body.dart';
import 'package:wqty/nearby/presentation/widgets/appBar_nearby.dart';
import 'package:wqty/schedule/presentation/screens/schedule_screen_body.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wqty/schedule/presentation/widgets/schedule_app_bar.dart';
import 'package:wqty/setting/presentation/widgets/setting_app_bar.dart';

import '../../Authentication/presentation/Widgets/custom_on_boarding.dart';
import '../../setting/presentation/screens/setting_body_screen.dart';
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
  confirmPasswordAuth,
  writeReview,
  age,
  oldPassword,
  newPassword,
  confirmPasswordSetting,
  feedbackWriteReview,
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
  static String userName = getDataFromShared(key: "name")??"";

  static String getTimeOfDay(int hour) {
    if (hour >= 3 && hour < 12) {
      return "morning";
    } else if (hour >= 12 && hour < 18) {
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


  static Future<String> getLocationFromCoordinates(double latitude, double longitude) async {
    try {
      if(latitude !=0 && longitude !=0){
        List<Placemark> placeMarks = await placemarkFromCoordinates(latitude, longitude);
        if (placeMarks != null && placeMarks.isNotEmpty) {
          Placemark placeMark = placeMarks[0];
          String address = '${placeMark.administrativeArea!.replaceAll("Governorate","")},${placeMark.country!}';
          KString.address= address;
          return  address;
        }
      }
    } catch (e) {
      print('Error retrieving location: $e');
    }
    return 'Location not found';
  }


  static String getDaysOrMonthsLeft(String date) {
    int daysLeft = DateTime.now().difference(DateTime.parse(date)).inDays;
    if (daysLeft == 0) {
      return KString.allReviewsTodayText;
    } else if (daysLeft <= 30) {
      return "$daysLeft ${KString.allReviewsDaysAgoText}";
    } else {
      return '${daysLeft ~/ 30} months left';
    }
  }

  static String convertSecondsToTime(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int remainingSeconds = seconds % 60;
    return "${hours.toString().padLeft(2, '0')} hr. ${minutes.toString().padLeft(2, '0')} min. ${remainingSeconds.toString().padLeft(2, '0')} sec";
  }
  static List bottomNavBarAppBarList = const [
    AppBarHome(),
    ScheduleAppBar(),
    AppBarNearby(),
    SettingAppBar()
  ];
  static List bottomNavBarBodyList = const [
    HomeBodyScreen(),
    ScheduleBody(),
    NearbyScreen(),
    SettingBodyScreen(),
  ];
  static List<String> bottomNavBarLabelsList = const [
    KString.bottomNavigationHome,
    KString.bottomNavigationSchedule,
    KString.bottomNavigationNearby,
    KString.bottomNavigationSettings
  ];
  static List<IconData> bottomNavBarIconsList = const [
    Icons.home,
    Icons.calendar_month,
    Icons.location_on,
    Icons.settings
  ];
  static List<TabItem> bottomNavBarItemsList = const[
    TabItem(
      icon: Icons.home,
      title:KString.bottomNavigationHome,
    ),
    TabItem(
      icon: Icons.calendar_month,
      title: KString.bottomNavigationSchedule,
    ),
    TabItem(
      icon: Icons.location_on,
      title: KString.bottomNavigationNearby,
    ),
    TabItem(
      icon: Icons.settings,
      title: KString.bottomNavigationSettings,
    ),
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
  // static SizedBox sizedBox(double height){
  //   return  SizedBox(height: height,);
  // }
  // static Expanded expandedSizedBox(int flex ,{double height=0}){
  //  return Expanded(
  //    flex: flex,
  //    child:  SizedBox(
  //      height: height,
  //    ),
  //  );
  // }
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
          color: KColors.errorColor,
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

  static String getDayName(String date) {
    final DateFormat formatter = DateFormat('EEEE');
    return formatter.format(DateTime.parse(date));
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
