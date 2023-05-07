

class KApiConstant {
 ///
 static  String? userToken="eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvbG9naW4iLCJpYXQiOjE2ODMyMDY0MDksImV4cCI6MTY4NTc5ODQwOSwibmJmIjoxNjgzMjA2NDA5LCJqdGkiOiI0anNhTW1mc3FoWnBKOGh0Iiwic3ViIjoiMSIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.a3DLAcuwedXleJgeb3xj-bacmAHAWcyqG45PwqGw8O4";
  static const baseUrl="https://backend.waqty.ml/";
  // static const loginUrl="api/auth/login";
  // static const registerUrl="api/auth/register";
  // static const genderUrl="api/auth/register/final";
  // static const verifyCodeUrl="api/auth/register/verify";
 // static const forgetPasswordUrl="api/auth/password/forget";
 static const resetPasswordUrl="api/auth/password/reset";
 static const homeCategoriesUrl="api/category";
 static const subCategoriesUrl="api/category/sub/";
 static const providersUrl="api/providers/";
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


///nearby
 static String searchLocationUrl(String place)=>"${baseUrl}api/search/location/$place";
 static String searchLocationImageUrl(String imageUrl)=> baseUrl +imageUrl;


 ///home

 static String lastAppointmentUrl= "${baseUrl}api/last/appointments";





}