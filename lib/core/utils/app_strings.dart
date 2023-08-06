import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/utils/app_constant.dart';

class AppStrings {



  static const reminderImage=  "assets/images/reminder_icon.png";

  ///
  static const popularImage=  "assets/images/popular_image.png";
  static const defaultImageAccountInfo=  "assets/images/male.png";






  static const notification="Notifications";
  static const reminderForAppointment="Reminder for appointment";
  static const appointmentSet="Appointment set";
  static const appointmentCancel="Appointment cancel";
  static const today="Today";
  static const deleteAll="Delete all";
  static const yesterday="Yesterday";
  static const youSetReminder="You set reminder for your appointment today!";
  static const appointmentSetIcon="assets/images/appointment_set.png";
  static const appointmentCancelIcon="assets/images/appoinement_cancel.png";



  static const backToHome="Back to Home";
  static const checkYourInternet="please check your internet connection and try again";

 static const  signInFormFieldText= "Phone or email ";
 static const  signInFormFieldPassword = "Password";



 static const  genderChoose = "choose your gender ";












  static const  enterRightPassword="Enter right password";

  static const thankYouForFeedback="Thank you for your feedback";

  static const  homeAppBarLocationText="LOCATION" ;
  ///

  static String address = "";


  // static String homeNameLocation = "${KConstant.getLocationFromCoordinates(30.7264994, 30.6502992)}";
      // "${KConstant.getLocationFromCoordinates(
      // KConstant.getDataFromShared(key: 'latitude'), KConstant.getDataFromShared(key: 'longitude'))}";
      // "${KConstant.getDataFromShared(key: 'latitude') ?? "empty1"},,,,,,${KConstant.getDataFromShared(key: 'longitude') ?? "empty2"}";


  static const  bottomNavigationHome="Home" ;
  static const  bottomNavigationNearby="Nearby Places" ;
  static const  bottomNavigationSettings="Settings" ;




  static const  subCategoryTitle="Search for a Doctor" ;

  static const  providersDateAndTimeText="Date & Time" ;
  static const  providerWaitingMin="min" ;






  static const  appointmentTypeExaminationText="Examination" ;
  static const  appointmentTypeReExaminationText="Re-Examination" ;
  static const  noPlaceText1 = " It looks like the service provider is not available on this day. Please select a different date";



  ///schedule














  ///nearby


///
  ///
  ///
  /// settings
  static const  oldPassword="Old Password" ;
  static const  newPassword="New Password" ;


  static const  allReviewsTodayText="Today" ;
  static const  allReviewsDaysAgoText="Days Ago";
  static const  allReviewsMonthsLeftText="months left";

  static const  passwordUpdatedSuccessfully="Password updated Successfully" ;
  static const  updateSuccessfully="Updated successfully";


  static const  giveUsFeedback="Give us Feedback" ;
  static const  submit="Submit" ;
  static const  settings="Settings" ;
  static const  appRelated="App Related" ;
  static const  messageUs="Message us" ;
  static const  allReviews="All Reviews" ;
  static const  inviteFriends="Invite Friends" ;
  static const  writeReview="Write a review" ;
  static const  otherSettings="Other Settings" ;
  static const  uploadImage="Upload image" ;
  static const  name="Name";
  static const  email="Email";
  static const  phone="Phone";
  static const  gender="Gender";
  static const  location="Location";
  static const  one="1";
  static const  save="Save";
  static const  accountInfo="Account info" ;
  static const  changePassword="Change password" ;
  static const  logout="Log out" ;
  static const  feedbackText="Your feedback will apper on AppStore & PlayStore feedback section" ;



  static const  errorToast="check your internet connection" ;


  ///
///
///
///
///




  ///auth
  static const onLoadingState = "OnLoadingState";
  static const notOnLoadingState = "notOnLoadingState";

  static const appName="Waqty";
  static const onBoarding1Title = "Find nearby Places";
  static const onBoarding2Title = "Book Appointment";
  static const onBoarding3Title = "Get notified about your visit";
  static const onBoarding1Description = "Explore Hundreds of salons, barber and clinics around you.";
  static const onBoarding2Description = "Book free appointments and save your time.";
  static const onBoarding3Description = "Using our application, you will never miss a booked appointment.";
  static const textSkipOnBoarding="Skip";
  static const textTitleBoarding = "Book a visit\n easy & fast";
  static const textForBoarding = "Find best services for your best \nday routine ";
  static const textSignIn = "Sign In";
  static const textRegister = "Register";

  static const textStartSearch="Or Start to\t";
  static const textSearchNow="Search Now";

  static const  signInScreenTitle = "Let's sign you in";
  static const  signInScreenText = "Welcome back.\nyou have been missed!";
  static const  signInForgetPassword = "Forget Password?";
  static const  signInHaveAccount = "Don't have an account? ";


  static const registerScreenTitle = "Let’s Create a account!";
  static const registerScreenText = "Hope your’re doing well!";
  static const textNext = "Next";
  static const  registerHaveAccount = "Already have account? ";


  static const genderTitle = "What’s your gender";
  static const maleGender = "Male";
  static const femaleGender = "Female";



  static const  forgetPasswordTitle= "Forget Password?";
  static const  forgetPasswordText= "Hello There. \nyou forget your password?";
  static const textConfirm = "Confirm";


  static const verificationTitle = "Verification!";
  static const verificationTextHey = "Hey ";
  static const verificationTextVerify = "Let's verify your account!";
  static const verificationSubTextVerification = "verification code sent on ";
  static const verificationResendIn = "Resend in";
  static const verificationCodeIsNotValidText = "verification code is not valid.";


  static const  resetPasswordTitle="Reset Password";
  static String resetPasswordText(String name)=>"Hey $name\nRemember this time!";


  ///home
  static String homeNameText="Good ${KConstant.getTimeOfDay(DateTime.now().hour)} ! ${CacheHelper.getStringDataFromShared(saveNameToShared)??""}";
  static const  homeText1="How are you today?" ;
  static const  homeCategoriesText="Categories" ;
  static const  homeComingAppointmentText="Upcoming appointment" ;
  static const  homeSeeAllText="See all" ;
  static const  homeNoComingAppointment="No Upcoming appointment" ;
  static const  homeNoComingAppointmentMakeOne="make one now !" ;
  static const  homePopularText="Popular" ;


  static const  subCategoryMajorText="Most Chosen Majors" ;
  static const  subCategoryOtherMajorText="Other Majors" ;
  static const  subCategoryComingSoonText="Coming Soon" ;


  static const  writeReviewsRecommendText="Would you recommend Dr. Peter Wells to your friends?" ;
  static const  writeReviewsYesText="Yes" ;
  static const  writeReviewsNoText="No" ;
  static const  writeReviewsRateText="How would you rate your overall experience with Dr. Peter Wells service?" ;
  static const  writeReviewsButtonText="Send Review" ;


  static const  homeSearch="Search" ;
  static const  searchNotFoundText2="It seems we couldn't find any results matching your search. Don't worry, we're here to help! Feel free to try a different search name or explore our other amazing options." ;


  static const  allReviewsText="All Review" ;
  static const  allReviewsButtonAgoText="Write a Review" ;


  static const  providersTextFee="\n/fee";
  static const  providerDetailsRatingText="Rating" ;
  static const  providerDetailsClientsText="Clients" ;
  static const  providerDetailsRating="out of 5.0" ;
  static const  providerDetailsPlus="+";
  static const  providerDetailsAbout="About" ;
  static const  providerDetailsReadMore="Read more" ;
  static const  providerDetailsReadLess="Read less" ;
  static const  providerDetailsServices="Services" ;
  static const  providerDetailsLocation="Location" ;
  static const  providerDetailsLocationError="No Location Found" ;
  static const  providerDetailsReviews="Reviews" ;
  static const  providerDetailsNoReviews="No Reviews Yet ! Add one " ;
  static const  providerDetailsButtonText="Make Appointment" ;



  static const  searchNotFoundText1="Oops! " ;
  static const  noTimesFoundText1 = "It looks like the service provider is not available on this day. Please select a different date";
  static const  appointmentScheduleText="Schedule" ;
  static const  appointmentSlotsText="Slots" ;
  static const  appointmentMorningText="Morning" ;
  static const  appointmentAfternoonText="Afternoon" ;
  static const  appointmentEveningText="Evening" ;
  static const  appointmentTimeText="Time" ;
  static const  appointmentTypeText="Appointment Type" ;
  static const  examineText="EXAMINE" ;
  static const  reExamineText="REEXAMINE" ;
  static const  makeAppointmentButtonText="Confirm Appointment" ;
  static const  fillAllFieldsText="fill all fields" ;


  static const  confirmAppointmentConfirmation="Confirmation" ;
  static const  confirmAppointmentAnotherOne="I book for another one" ;
  static const  confirmAppointmentGender="Gender *" ;
  static const  confirmAppointmentBookingDetails="Booking details";
  static const  confirmAppointmentTypes= "Appointment Type";
  static const  confirmAppointmentPrice= "Appointment Price";
  static const  confirmAppointmentPriceEGP= "EGP";
  static const  confirmAppointmentChooseGender= "choose the gender";



  static const  approvedConfirmAppointment= "Appointment Approved!";
  static const  approvedConfirmAppointmentId= "Your appointment is confirmed your id is ";
  static const  approvedConfirmAppointmentButton= "Back to home";






  ///schedule
  static const  bottomNavigationSchedule="Schedule" ;
  static const  scheduleUpcoming= "Upcoming";
  static const  scheduleCompleted= "Completed";
  static const  scheduleCanceled= "Canceled";
  static const  noScheduleReady= "Ready\t";
  static const  noScheduleToBook= "to book?\n\tNo\t";
  static const  noScheduleAppointment= "\tappointments yet.\n";
  static const  noScheduleStart = "Start\t";
  static const  noScheduleMakeNew = "scheduling and make the most of your time!";
  static const  scheduleButtonCancel= "Cancel";
  static const  scheduleButtonReschedule= "Reschedule";
  static const  scheduleButtonWriteReview= "Write a Review";
  static const  scheduleButtonRebook= "Re-book";




  static const  scheduleDetailsDate= "Date";
  static const  scheduleDetailsSlots= "Slots";
  static const  scheduleDetailsTime= "Time";
  static const  scheduleDetailsTurn= "Your turn";
  static const  scheduleDetailsCurrentAppointment= "Current appointment";
  static const  scheduleDetailsWaitingTime= "Your approximate waiting time is";

















  ///core
  static const netWorkErrorText = "Network Error";
  static const checkInternetText = "Please check your internet connection and try again!";
  static const backText = "Back";
  static const error404Text = "Error 404";
  static const errorText = "Error";
  static const cantFindPlaceText = "Can't find this place";




  ///text_field

  static const registerFormFieldFirstName = "First Name";
  static const registerFormFieldLastName = "Last Name";
  static const registerFormFieldEmail = "email";
  static const registerFormFieldCode = "+20";
  static const registerFormFieldPhone = "phone number";
  static const registerFormFieldPassword = "Password";
  static const  confirmPassword="Confirm Password";
  static const  confirmAppointmentPhoneNumber="Phone Number *" ;
  static const  typeHere="Type here" ;
  static const  underScore="_" ;
  static const  writeReviewsHintControllerText="Write review...." ;
  static const  confirmAppointmentName="Name *" ;
  static const  confirmAppointmentAge="Age *" ;

  static const validateTextFieldPhone = "Enter right Phone";
  static const validateTextFieldPassword = "Password is too short";
  static const validateTextFieldConfirmPassword = "Password not identical";
  static const validateTextFieldFirstName = "Enter First Name";
  static const validateTextFieldLastName = "Enter Last Name";
  static const validateTextFieldEmail = "Enter Valid Email";
  static const validateTextFieldCode = "Code is Wrong";
  static const validateTextFieldReview = "you should write review";
  static const validateTextFieldName = "Enter Name";
  static const validateTextFieldAge = "Enter The age";




  ///api

  static const contentType = "Content-Type";
  static const applicationJson = "application/json";
  static const appAuthorization = "Authorization";
  static const appBearer = "Bearer";









  /// shared

  static const saveIsOnBoardingToShared = "ON_BOARDING";
  static const saveTokenToShared = "TOKEN";
  static const saveImageToShared = "IMAGE";
  static const saveNameToShared = "NAME";
  static const saveLatitudeToShared = "LATITUDE";
  static const saveLongitudeToShared = "LONGITUDE";
  static const saveGetCategoriesToShared = "GET_CATEGORIES";
  static const saveLastAppointmentToShared = "LAST_APPOINTMENT";
  static const savePopularProviderToShared = "POPULAR_PROVIDER";
  static saveSubCategoriesToShared(int id) => "SUB_CATEGORIES_$id";
  static saveGetProvidersToShared(int id) => "GET_PROVIDERS_$id";
  static saveGetProviderDetailsToShared(int id) => "PROVIDER_DETAILS_$id";
  static const saveGetAllScheduleToShared = "GET_ALL_SCHEDULE";
  static saveGetScheduleDetailsToShared(int id) => "SCHEDULE_DETAILS_$id";



}