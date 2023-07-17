import 'package:wqty/core/utils/app_constant.dart';

class AppStrings {
  static const appName="Waqty";
  static const textSkipOnBoarding="Skip";


  static const splashImage = 'assets/Logo/splash.png';
  static const onBoarding1Title = "Find nearby Places";
  static const onBoarding2Title = "Book Appointment";
  static const onBoarding3Title = "Get notified about your visit";
  static const onBoarding1Image = "assets/images/OnBoard1.png";
  static const onBoarding2Image = "assets/images/OnBoard2.png";
  static const onBoarding3Image = "assets/images/OnBoard3.png";
  static const errorImage=  "assets/images/error_image.png";
  static const reminderImage=  "assets/images/reminder_icon.png";

  ///
  static const popularImage=  "assets/images/popular_image.png";
  static const defaultImageAccountInfo=  "assets/images/male.png";

  static const onBoarding1Description = "Explore Hundreds of salons, barber and clinics around you.";
  static const onBoarding2Description = "Book free appointments and save your time.";
  static const onBoarding3Description = "Using our application, you will never miss a booked appointment.";

  static const boardingImage = "assets/images/sign_register.png";
  static const textTitleBoarding = "Book a visit\n easy & fast";
  static const textForBoarding = "Find best services for your best \nday routine ";
  static const textSignIn = "Sign In";
  static const textRegister = "Register";
  static const textStartSearch="Or Start to ";
  static const textSearchNow="Search Now";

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


  static const error404="Error 404";
  static const backToHome="Back to Home";
  static const checkYourInternet="please check your internet connection and try again";

  static const  signInScreenTitle = "Let's sign you in";
 static const  signInScreenText = "Welcome back.\nyou have been missed!";
 static const  signInFormFieldText= "Phone or email ";
 static const  signInFormFieldPassword = "Password";
 static const  signInForgetPassword = "Forget Password?";
 static const  signInHaveAccount = "Don't have an account? ";

 static const registerScreenTitle = "Let’s Create a account!";
 static const registerScreenText = "Hope your’re doing well!";
 static const registerFormFieldFirstName = "First Name";
 static const registerFormFieldLastName = "Last Name";
 static const registerFormFieldEmail = "email";
 static const registerFormFieldCode = "+20";
 static const registerFormFieldPhone = "phone number";
 static const registerFormFieldPassword = "Password";
 static const textNext = "Next";
 static const  registerHaveAccount = "Already have account? ";
 static const  genderChoose = "choose your gender ";


  static const verificationTitle = "Verification!";
  static const verificationTextHey = "Hey ";
  static const verificationTextVerify = "Let's verify your account!";
  static const verificationSubTextVerification = "verification code sent on ";
  static const verificationResendIn = "Resend in";
  static const textConfirm = "Confirm";

  static const genderTitle = "What’s your gender";
  static const maleGender = "Male";
  static const femaleGender = "Female";
  static const maleGenderImage = "assets/images/male.png";
  static const femaleGenderImage = "assets/images/female.png";

  static const  forgetPasswordTitle= "Forget Password?";
  static const  forgetPasswordText= "Hello There. \nyou forget your password?";


  static const  resetPasswordTitle="Reset Password";
  static const  enterRightPassword="Enter right password";
  static String resetPasswordText(String name)=>"Hey $name\nRemember this time!";

  static const  confirmPassword="Confirm Password";
  static const thankYouForFeedback="Thank you for your feedback";

  static const  homeAppBarLocationText="LOCATION" ;
  ///

  static String address = "";


  // static String homeNameLocation = "${KConstant.getLocationFromCoordinates(30.7264994, 30.6502992)}";
      // "${KConstant.getLocationFromCoordinates(
      // KConstant.getDataFromShared(key: 'latitude'), KConstant.getDataFromShared(key: 'longitude'))}";
      // "${KConstant.getDataFromShared(key: 'latitude') ?? "empty1"},,,,,,${KConstant.getDataFromShared(key: 'longitude') ?? "empty2"}";

  static String homeNameText="Good ${KConstant.getTimeOfDay(DateTime.now().hour)} ! ${KConstant.userName}";
  static const  homeText1="How are you today?" ;
  static const  homeCategoriesText="Categories" ;
  static const  homeComingAppointmentText="Upcoming appointment" ;
  static const  homeNoComingAppointmentMakeOne="make one now !" ;
  static const  homeNoComingAppointment="No Upcoming appointment" ;

  static const  homePopularText="Popular " ;
  static const  homeSeeAllText="See all" ;
  static const  homeSearch="Search" ;
  static const  homePopularImage="assets/images/popular_image.png" ;
  static const  bottomNavigationHome="Home" ;
  static const  bottomNavigationSchedule="Schedule" ;
  static const  bottomNavigationNearby="Nearby Places" ;
  static const  bottomNavigationSettings="Settings" ;

  static const  searchNotFoundText1="Oops! " ;
  static const  searchNotFoundText2="It seems we couldn't find any results matching your search. Don't worry, we're here to help! Feel free to try a different search name or explore our other amazing options." ;



  static const  subCategoryTitle="Search for a Doctor" ;
  static const  subCategoryMajorText="Most Chosen Majors" ;
  static const  subCategoryOtherMajorText="Other Majors" ;
  static const  subCategoryComingSoonText="Coming Soon" ;
  static const  subCategoryComingSoonImage="assets/images/coming_soon.png" ;

  static const  providersTextFee="\n/fee";
  static const  providersDateAndTimeText="Date & Time" ;
  static const  providerWaitingMin="min" ;

  static const  providerDetailsRatingText="Rating" ;
  static const  providerDetailsClientsText="Clients" ;
  static const  providerDetailsRating="out of 5.0" ;
  static const  providerDetailsAbout="About" ;
  static const  providerDetailsServices="Services" ;
  static const  providerDetailsLocation="Location" ;
  static const  providerDetailsReviews="Review" ;
  static const  providerDetailsNoReviews="No Reviews Yet ! Add one " ;

  static const  providerDetailsReadMore="Read more" ;
  static const  providerDetailsReadLess="Read less" ;
  static const  providerDetailsLocationImage="assets/images/map_img.png" ;

  static const  appointmentScheduleText="Schedule" ;
  static const  appointmentSlotsText="Slots" ;
  static const  appointmentMorningText="Morning" ;
  static const  appointmentAfternoonText="Afternoon" ;
  static const  appointmentEveningText="Evening" ;
  static const  appointmentTimeText="Time" ;
  static const  appointmentTypeText="Appointment Type" ;
  static const  appointmentTypeExaminationText="Examination" ;
  static const  appointmentTypeReExaminationText="Re-Examination" ;
  static const  makeAppointmentButtonText="Confirm Appointment" ;
  static const  confirmAppointmentConfirmation="Confirmation" ;
  static const  confirmAppointmentAnotherOne="I book for another one" ;
  static const  confirmAppointmentName="Name *" ;
  static const  confirmAppointmentPhoneNumber="Phone Number *" ;
  static const  confirmAppointmentGender="Gender *" ;
  static const  confirmAppointmentAge="Age *" ;
  static const  confirmAppointmentBookingDetails="Booking details";
  static const  confirmAppointmentTypes= "Appointment Type";
  static const  confirmAppointmentPrice= "Appointment Price";
  static const  confirmAppointmentPriceEGP= "EGP";
  static const  confirmAppointmentChooseGender= "choose the gender";
  static const  noTimesImage = "assets/images/no_available_times.png";
  static const  noTimesFoundText1 = "It looks like the service provider is not available on this day. Please select a different date";
  static const  noPlaceText1 = " It looks like the service provider is not available on this day. Please select a different date";



  ///schedule
  static const  scheduleUpcoming= "Upcoming";
  static const  scheduleCompleted= "Completed";
  static const  scheduleCanceled= "Canceled";
  static const  scheduleButtonCancel= "Cancel";
  static const  scheduleButtonReschedule= "Reschedule";
  static const  scheduleButtonWriteReview= "Write a Review";
  static const  scheduleButtonRebook= "Re-book";
  static const  noScheduleReady= "Ready\t";
  static const  noScheduleToBook= "to book?\n\tNo\t";
  static const  noScheduleAppointment= "\tappointments yet.\n";
  static const  noScheduleStart = "Start\t";
  static const  noScheduleMakeNew = "scheduling and make the most of your time!";
  static const  noScheduleImage = "assets/images/no_item.png";


  static const  scheduleDetailsDate= "Date";
  static const  scheduleDetailsSlots= "Slots";
  static const  scheduleDetailsTime= "Time";
  static const  scheduleDetailsTurn= "Your turn";
  static const  scheduleDetailsCurrentAppointment= "Current appointment";
  static const  scheduleDetailsWaitingTime= "Your approximate waiting time is";



  static const  approvedConfirmAppointment= "Appointment Approved!";
  static const  approvedConfirmAppointmentId= "Your appointment is confirmed your id is ";
  static const  approvedConfirmAppointmentButton= "Back to home";
  static const  approvedConfirmAppointmentImage= "assets/images/approved.png";




  static const  providerDetailsButtonText="Make Appointment" ;
  ///nearby
  static const  nearByImage  ="assets/images/location.png";


///
  ///
  ///
  /// settings
  static const  oldPassword="Old Password" ;
  static const  newPassword="New Password" ;


  static const  allReviewsText="All Review" ;
  static const  allReviewsTodayText="Today" ;
  static const  allReviewsDaysAgoText="Days Ago" ;
  static const  allReviewsButtonAgoText="Write a Review" ;
  static const  passwordUpdatedSuccessfully="Password updated Successfully" ;
  static const  updateSuccessfully="Updated successfully";

  static const  writeReviewsHintControllerText="Write review...." ;
  static const  writeReviewsRecommendText="Would you recommend Dr. Peter Wells to your friends?" ;
  static const  writeReviewsYesText="Yes" ;
  static const  writeReviewsNoText="No" ;
  static const  writeReviewsRateText="How would you rate your overall experience with Dr. Peter Wells service?" ;
  static const  writeReviewsButtonText="Send Review" ;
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
  static const  typeHere="Type here" ;
  static const  feedbackText="Your feedback will apper on AppStore & PlayStore feedback section" ;



  static const  errorToast="check your internet connection" ;


  ///
///
///
///
///



  static const contentType = "Content-Type";
  static const applicationJson = "application/json";
  static const appAuthorization = "Authorization";
  static const appBearer = "Bearer";
















}