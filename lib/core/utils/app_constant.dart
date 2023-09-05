
import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:date_picker_timeline/extra/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/features/authentication/presentation/widgets/custom_on_boarding.dart';
import 'package:wqty/features/home/presentation/screens/home_screen_body.dart';
import 'package:wqty/features/home/presentation/widgets/home_app_bar.dart';
import 'package:wqty/features/nearby/presentation/screens/nearby_screen_body.dart';
import 'package:wqty/features/nearby/presentation/widgets/appBar_nearby.dart';
import 'package:wqty/features/schedule/presentation/screens/schedule_screen_body.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wqty/features/schedule/presentation/widgets/schedule_app_bar.dart';
import 'package:wqty/features/setting/presentation/screens/setting_body_screen.dart';
import 'package:wqty/features/setting/presentation/widgets/setting_app_bar.dart';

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







  static String userName = CacheHelper.getStringDataFromShared("name")??"";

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
          AppStrings.address= address;
          return  address;
        }
      }
    } catch (e) {
      // print('Error retrieving location: $e');
    }
    return 'Location not found';
  }
  static String getDaysOrMonthsLeft(String date,String time) {
    var dateLeft = DateTime.now().difference(DateTime.parse("$date $time"));
    if (dateLeft.inDays == 0  && dateLeft.inHours <24) {
      return AppStrings.allReviewsTodayText;
    } else if (dateLeft.inDays <= 30) {
      return "${dateLeft.inDays} ${AppStrings.allReviewsDaysAgoText}";
    } else {
      return '${dateLeft.inDays ~/ 30} ${AppStrings.allReviewsMonthsLeftText}';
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
  static List bottomNavBarBodyList = [
    HomeBodyScreen(),
    ScheduleBody(),
    const  NearbyScreen(),
    const SettingBodyScreen(),
  ];
  // static List<String> bottomNavBarLabelsList = const [
  //   KString.bottomNavigationHome,
  //   KString.bottomNavigationSchedule,
  //   KString.bottomNavigationNearby,
  //   KString.bottomNavigationSettings
  // ];
  // static List<IconData> bottomNavBarIconsList = const [
  //   Icons.home,
  //   Icons.calendar_month,
  //   Icons.location_on,
  //   Icons.settings
  // ];
  static List<TabItem> bottomNavBarItemsList = const[
    TabItem(
      icon: Icons.home,
      title:AppStrings.bottomNavigationHome,
    ),
    TabItem(
      icon: Icons.calendar_month,
      title: AppStrings.bottomNavigationSchedule,
    ),
    TabItem(
      icon: Icons.location_on,
      title: AppStrings.bottomNavigationNearby,
    ),
    TabItem(
      icon: Icons.settings,
      title: AppStrings.bottomNavigationSettings,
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

///
///
///
///



  static List onBoardingList = const [
    CustomOnBoarding(
      title: AppStrings.onBoarding1Title,
      image: ImageAsset.onBoarding1Image,
      description: AppStrings.onBoarding1Description,
    ),
    CustomOnBoarding(
      title: AppStrings.onBoarding2Title,
      image: ImageAsset.onBoarding2Image,
      description: AppStrings.onBoarding2Description,
    ),
    CustomOnBoarding(
      title: AppStrings.onBoarding3Title,
      image: ImageAsset.onBoarding3Image,
      description: AppStrings.onBoarding3Description,
    ),
  ];

  static void errorAlertDialog(BuildContext context,String image,String title,String? content ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          backgroundColor: KColors.whiteColor,
          contentPadding:
              EdgeInsets.symmetric(vertical: 15.0.h, horizontal: 15.0.w),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.clear,
                      size: 16.r,
                      color: KColors.blackColorMediumSize,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              SvgPicture.asset(
                image,
                width: 87.w,
                height: 103.h,
              ),
              SizedBox(
                height: 10.h,
              ),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontSize: 26.sp, color: KColors.blackColorMediumSize),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 15.h,
              ),
              Text(
                content??AppStrings.checkInternetText,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 12.sp, color: KColors.checkConnectionColor),
                textAlign: TextAlign.center,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                width: double.infinity,
                child: ElevatedButton(
                  style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
                      foregroundColor:
                          MaterialStateProperty.all(KColors.whiteColor)),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.0.h),
                    child: const Text(AppStrings.backText),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }




}


/*shared
* taken
* name
* boarding
* */
