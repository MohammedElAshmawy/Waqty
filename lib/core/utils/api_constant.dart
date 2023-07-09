

import 'package:wqty/core/utils/app_constant.dart';

class KApiConstant {
 ///
 static String? userToken=KConstant.getDataFromShared(key: "token");
 // static String? userToken="eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvbG9naW4iLCJpYXQiOjE2ODQ5NjYyODAsImV4cCI6MTY4NzU1ODI4MCwibmJmIjoxNjg0OTY2MjgwLCJqdGkiOiJxRWVmODZrZkdxMTVUb1U5Iiwic3ViIjoiMSIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.5wr58rAZ7JvSsZK6ZWBjI6hzFB7xgVWocMep7bUdHkM";
  static const baseUrl="https://backend.waqty.ml/";
 // static const providerTimesUrl="api/provider/time";

 ///
 // static const searchUrl="api/search/";
 // static const searchLocationUrl="api/search/location/";

 // static const getUserDataUrl="api/setting/get/data";
 static const updatePassword="api/setting/update/password";
 static const updateProfile="api/setting/update/profile";
 static const giveFeedback="api/feedback/our/add";
 static const getReviewData="api/feedback/our/get/all";
///.........
///


 ///auth

 static String loginUrl()=>"${baseUrl}api/auth/login";
 static String registerUrl()=>"${baseUrl}api/auth/register";
 static String genderUrl()=>"${baseUrl}api/auth/register/final";
 static String verifyCodeUrl()=>"${baseUrl}api/auth/register/verify";
 static String forgetPasswordUrl()=>"${baseUrl}api/auth/password/forget";
 static String resetPasswordUrl()=>"${baseUrl}api/auth/password/reset";

 ///home
 static String homeCategoriesUrl()=> "${baseUrl}api/category";
 static String homePopularProviderUrl()=> "${baseUrl}api/provider/popular";
 static String homeSubCategoriesUrl(int id)=> "${baseUrl}api/category/sub/$id";
 static String homeProvidersUrl(int id)=> "${baseUrl}api/providers/$id";
 static String homeProviderDetailsUrl(int id)=> "${baseUrl}api/provider/details/$id";
 static String homeAddReviewForProviderUrl()=> "${baseUrl}api/feedback/provider/add";
 static String homeLastAppointmentUrl()=> "${baseUrl}api/last/appointment";
 static String addAppointmentUrl()=> "${baseUrl}api/request/appointment";
 static String searchUrl(String name)=> "${baseUrl}api/search/$name";
 static String providerTimesUrl()=> "${baseUrl}api/provider/time";

/// image
 static String getImageFromApi(String imageUrl)=> baseUrl +imageUrl;

 /// schedule
 static String schedulesUrl()=> "${baseUrl}api/schedule";
 static String scheduleDetailsUrl(int id)=> "${baseUrl}api/schedule/details/$id";
 static String scheduleCancelUrl()=> "${baseUrl}api/schedule/cancel";


 ///nearby
 static String searchLocationUrl(String place)=>"${baseUrl}api/search/location/$place";
 static String searchLocationImageUrl(String imageUrl)=> baseUrl +imageUrl;

 /// setting

 static String settingGetUserDataUrl()=> "${baseUrl}api/setting/get/data";
 static String settingUpdateDataUrl()=> "${baseUrl}api/setting/update/profile";
 static String settingUpdatePasswordDataUrl()=> "${baseUrl}api/setting/update/password";
 static String settingGiveFeedbackUrl()=> "${baseUrl}api/feedback/our/add";


 ///home

 // static String lastAppointmentUrl= "${baseUrl}api/last/appointments";





}