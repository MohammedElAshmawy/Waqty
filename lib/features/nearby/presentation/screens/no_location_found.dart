// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:wqty/core/utils/app_colors_white_theme.dart';
// import 'package:wqty/core/utils/app_strings.dart';
// import 'package:wqty/core/utils/assets_manager.dart';
// import 'package:wqty/features/authentication/presentation/Widgets/button.dart';
//
// class NoLocationFoundScreen extends StatelessWidget {
//   const NoLocationFoundScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           leading: IconButton(
//             icon: Icon(
//               Icons.arrow_back_ios_new_rounded,
//               size: 18.r,
//               color: KColors.blackColor,
//             ),
//             onPressed: () {
//               Navigator.of(context).pop(context);
//             },
//           ),
//         ),
//         body: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24.0.w),
//           child: Stack(
//             alignment: Alignment.bottomCenter,
//             children: [
//               Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Spacer(
//                     flex: 2,
//                   ),
//                   Expanded(
//                     flex: 4,
//                     child: SvgPicture.asset(
//                       ImageAsset.noTimesImage,
//                       fit: BoxFit.fitWidth,
//                     ),
//                   ),
//                   SizedBox(height: 20.h),
//                   Center(
//                     child: RichText(
//                       text: TextSpan(
//                         style:
//                             Theme.of(context).textTheme.headlineLarge!.copyWith(
//                                   fontSize: 12.sp,
//                                   height: 1.2.h,
//                                   color: KColors.blackColorMediumSize,
//                                 ),
//                         children: [
//                           textSpanWidget(
//                               AppStrings.searchNotFoundText1, KColors.errorColor),
//                           textSpanWidget(AppStrings.noPlaceText1, null),
//                         ],
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                   const Spacer(
//                     flex: 3,
//                   ),
//                 ],
//               ),
//               button(context),
//             ],
//           ),
//         ));
//   }
//
//   TextSpan textSpanWidget(String text, Color? color) {
//     return TextSpan(
//       text: text,
//       style: TextStyle(
//         color: color,
//       ),
//     );
//   }
//
//   Widget button(BuildContext context) {
//     return Align(
//       alignment: Alignment.bottomCenter,
//       child: Padding(
//         padding:
//             EdgeInsets.only(bottom: MediaQuery.of(context).size.height * .03),
//         child: Button(
//             state: "",
//             child: const Text(
//               AppStrings.homeSearch,
//             ),
//             onPressed: () {
//               Navigator.pop(context);
//             }),
//       ),
//     );
//   }
// }
