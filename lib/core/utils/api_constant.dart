

class KApiConstant {
 ///
 static  String? userToken="eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2JhY2tlbmQud2FxdHkubWwvYXBpL2F1dGgvbG9naW4iLCJpYXQiOjE2ODE5MTg4OTksImV4cCI6MTY4NDUxMDg5OSwibmJmIjoxNjgxOTE4ODk5LCJqdGkiOiJ3Rnd4bkpSVng5UldiVFpFIiwic3ViIjoiNTEiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.t2c4yw80wvqiGvQUEWOsSbuOOeoCB75ZCuWLpmOzGuY";
  static const baseUrl="https://backend.waqty.ml/";
  // static const loginUrl="api/auth/login";
  static const registerUrl="api/auth/register";
  static const genderUrl="api/auth/register/final";
  static const verifyCodeUrl="api/auth/register/verify";
 static const forgetPasswordUrl="api/auth/password/forget";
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


///nearby
 static String searchLocationUrl(String place)=>"${baseUrl}api/search/location/$place";
 static String searchLocationImageUrl(String imageUrl)=> baseUrl +imageUrl;






}