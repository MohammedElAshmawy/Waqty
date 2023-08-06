class EndPoints {
  static const baseUrl = "https://backend.waqti.me/";

  ///auth

  static const loginUrl = "api/auth/login";
  static const registerUrl = "api/auth/register";
  static const genderUrl = "api/auth/register/final";
  static const verifyCodeUrl = "api/auth/register/verify";
  static const forgetPasswordUrl = "api/auth/password/forget";
  static const resetPasswordUrl = "api/auth/password/reset";

  ///home
  static String homeCategoriesUrl= "api/category";
  static String homeLastAppointmentUrl = "api/last/appointment";
  static String homePopularProviderUrl = "api/provider/popular";
  static String homeSubCategoriesUrl(int id)=> "api/category/sub/$id";
  static String homeProvidersUrl(int id)=> "api/providers/$id";
  static String homeProviderDetailsUrl(int id)=> "api/provider/details/$id";
  static String homeAddReviewForProviderUrl = "api/feedback/provider/add";
  static String providerTimesUrl = "api/provider/time";
  static String searchUrl(String name) => "api/search/$name";
  static String addAppointmentUrl = "api/request/appointment";


  ///schedule
  static String schedulesUrl = "api/schedule";
  static String scheduleDetailsUrl(int id)=> "api/schedule/details/$id";
  static String scheduleCancelUrl = "api/schedule/cancel";


  ///nearby
  static String searchLocationUrl(String place)=>"api/search/location/$place";


  /// setting

  static String settingGetUserDataUrl = "api/setting/get/data";
  static String settingUpdateDataUrl = "api/setting/update/profile";
  static String settingUpdatePasswordDataUrl = "api/setting/update/password";
  static String settingGiveFeedbackUrl = "api/feedback/our/add";
  static String settingGetReviewsUrl = "api/feedback/our/get/all";




  /// image
  static String? getImageFromApi(String imageUrl)=> baseUrl +imageUrl;
  static String? getImageFromShared(String? imageUrl)=> imageUrl?.replaceRange(0, baseUrl.length,"");



}
