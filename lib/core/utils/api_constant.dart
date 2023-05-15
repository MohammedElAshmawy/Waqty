

import 'package:wqty/core/utils/app_constant.dart';

class KApiConstant {
 ///
 static String? userToken=KConstant.getDataFromShared(key: "token");
  static const baseUrl="https://backend.waqty.ml/";
 // static const homeCategoriesUrl="api/category";
 // static const subCategoriesUrl="api/category/sub/";
 // static const providersUrl="api/providers/";
 static const providersDetailsUrl="api/provider/details/";
 // static const allReviewsUrl="api/feedback/provider/get/one/7";
 static const addReviewUrl="api/feedback/provider/add";
 static const providerTimesUrl="api/provider/time";
 static const addAppointmentUrl="api/request/appointment";

 ///
 static const searchUrl="api/search/";
 // static const searchLocationUrl="api/search/location/";

 static const getUserDataUrl="api/setting/get/data";
 static const updatePassword="api/setting/update/password";
 static const updateProfile="api/setting/update/profile";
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
 static String homeSubCategoriesUrl(int id)=> "${baseUrl}api/category/sub/$id";
 static String homeProvidersUrl(int id)=> "${baseUrl}api/providers/$id";


 static String getImageFromApi(String imageUrl)=> baseUrl +imageUrl;


 ///nearby
 static String searchLocationUrl(String place)=>"${baseUrl}api/search/location/$place";
 static String searchLocationImageUrl(String imageUrl)=> baseUrl +imageUrl;


 ///home

 static String lastAppointmentUrl= "${baseUrl}api/last/appointments";





}