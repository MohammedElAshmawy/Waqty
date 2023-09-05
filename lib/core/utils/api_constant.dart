

import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

class KApiConstant {
 ///
 static String? userToken=CacheHelper.getStringDataFromShared(AppStrings.saveTokenToShared);
  static const baseUrl="https://backend.waqty.ml/";



 ///home


 /// schedule
 // static String schedulesUrl()=> "${baseUrl}api/schedule";
 // static String scheduleDetailsUrl(int id)=> "${baseUrl}api/schedule/details/$id";
 // static String scheduleCancelUrl()=> "${baseUrl}api/schedule/cancel";


 ///nearby
 static String searchLocationUrl(String place)=>"${baseUrl}api/search/location/$place";
 static String searchLocationImageUrl(String imageUrl)=> baseUrl +imageUrl;

 /// setting

 static String settingGetUserDataUrl()=> "${baseUrl}api/setting/get/data";
 static String settingUpdateDataUrl()=> "${baseUrl}api/setting/update/profile";
 static String settingUpdatePasswordDataUrl()=> "${baseUrl}api/setting/update/password";
 static String settingGiveFeedbackUrl()=> "${baseUrl}api/feedback/our/add";
 static String settingGetReviewsUrl()=> "${baseUrl}api/feedback/our/get/all";


 ///home






}