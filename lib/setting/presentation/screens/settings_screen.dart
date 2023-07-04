// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:wqty/Settings/presentation/screens/account_info_screen.dart';
// import 'package:wqty/Settings/presentation/screens/feedback_screen.dart';
// import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
// import 'package:wqty/core/utils/app_constant.dart';
// import 'package:wqty/core/utils/app_strings.dart';
// import 'package:wqty/settings/presentation/screens/change_password.dart';
// // import '../../../core/utils/app_size.dart';
//
// class settingsScreen extends StatelessWidget {
//   const settingsScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // KSize().init(context);
//     MediaQueryData queryData=MediaQuery.of(context);
//     return Scaffold(
//       appBar: settingAppbar(context),
//       body: Padding(
//         padding: EdgeInsets.only(left: 24.w),
//         child: SizedBox(
//           height: queryData.size.height-settingAppbar(context).preferredSize.height-queryData.padding.top,
//           child: SingleChildScrollView(
//             child: SizedBox(
//               height:700.h,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: 25.h),
//                   appRelatedText(context),
//                   SizedBox(height: 4.h),
//                   messageUsRow(context),
//                   separator(context),
//                   SizedBox(height: 4.h),
//                   allReviewsRow(context),
//                   separator(context),
//                   SizedBox(height: 4.h),
//                   giveUsFeedbackRow(context),
//                   separator(context),
//                   SizedBox(height: 4.h),
//                   inviteFriendsRow(context),
//                   separator(context),
//                   SizedBox(height: 4.h),
//                   writeReviewRow(context),
//                   separator(context),
//                   SizedBox(height: 15.h),
//                   otherSettingsText(context),
//                   SizedBox(height: 12.h,),
//                   accountInfoRow(context),
//                   separator(context),
//                   changePasswordRow(context),
//                   separator(context),
//                   SizedBox(height: 18.h,),
//                   logOutText(context),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// AppBar settingAppbar(BuildContext context) {
//   return AppBar(
//     elevation: 0.0,
//     backgroundColor: KColors.backgroundColor,
//     title: Center(
//       child: Text(
//         KString.settings,
//         style: Theme.of(context)
//             .textTheme
//             .bodyMedium!
//             .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
//       ),
//     ),
//   );
// }
//
// Text appRelatedText (BuildContext context){
//   return Text(KString.appRelated,
//     style: GoogleFonts.ibmPlexSansKr().copyWith(
//         fontSize: 13.sp,
//         fontWeight: FontWeight.w400,
//         color: KColors.greyColorWithNotOpacityThink
//     ),
//   );
// }
//
// Row messageUsRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.messageUs,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           /// navigate to message us page
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Row allReviewsRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.allReviews,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           /// navigate to all reviews page
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Row giveUsFeedbackRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.giveUsFeedback,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           KConstant.navigateToNextScreen(context, const feedbackScreen());
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Row inviteFriendsRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.inviteFriends,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           /// navigate to invite page
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Row writeReviewRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.writeReview,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           /// navigate to write review page
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Text otherSettingsText (BuildContext context){
//   return Text(
//     KString.otherSettings,
//     style: GoogleFonts.ibmPlexSansKr().copyWith(
//         fontSize: 14.sp,
//         fontWeight: FontWeight.w400,
//         color: KColors.greyColorWithNotOpacityThink
//     ),
//   );
// }
//
// Row accountInfoRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.accountInfo,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           KConstant.navigateToNextScreen(context, const accountInfoScreen());
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Row changePasswordRow (BuildContext context){
//   return Row(
//     children: [
//       Text(
//         KString.changePassword,
//         style: GoogleFonts.ibmPlexSansKr().copyWith(
//             fontSize:14.sp,
//             fontWeight: FontWeight.w500,
//             color: KColors.babyDarkColor),
//       ),
//       const Spacer(),
//       IconButton(
//         onPressed: (){
//           KConstant.navigateToNextScreen(context,const  changePasswordScreen());
//         },
//         icon:  Icon(
//           Icons.arrow_forward_ios_outlined,
//           size: 14.sp,
//           color: KColors.arrowColor,
//         ),
//       ),
//     ],
//   );
// }
//
// TextButton logOutText (BuildContext context){
//   return TextButton(
//     onPressed: (){},
//     child: Text(
//       KString.logout,
//       style: GoogleFonts.ibmPlexSansKr().copyWith(
//           fontSize: 16.sp,
//           fontWeight: FontWeight.w500,
//           color: KColors.redColor
//       ),
//     ),
//   );
// }
//
// Widget separator (BuildContext context){
//   return Padding(
//     padding:  EdgeInsets.only(right: 24.0.w),
//     child: Container(
//       height: 1.h,
//       width: double.infinity,
//       decoration: BoxDecoration(
//           color: KColors.greyOfWhite,
//           borderRadius: BorderRadius.circular(10.r)
//       ),
//     ),
//   );
// }