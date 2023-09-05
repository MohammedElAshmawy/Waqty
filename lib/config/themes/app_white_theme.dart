import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';


ThemeData themeData() =>
    ThemeData(
      fontFamily: "Inter",
      useMaterial3: true,
      // backgroundColor:KColors.backgroundColor ,
      appBarTheme: AppBarTheme(
        elevation: 0.0,
        backgroundColor: KColors.backgroundColor,
        surfaceTintColor: KColors.backgroundColor,
        shadowColor: KColors.backgroundColor,
          toolbarHeight: kToolbarHeight,
        centerTitle: false,

      ),



      textTheme: const TextTheme(
        displayLarge:  TextStyle(
          fontWeight: FontWeight.bold,
        ),
        displayMedium:  TextStyle(
          fontWeight: FontWeight.w500,
        ),
        headlineMedium:  TextStyle(
          fontWeight: FontWeight.w400,
        ),
        headlineLarge:  TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),


      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(KColors.greenColor),
          foregroundColor: MaterialStateProperty.all(KColors.blackColorMediumSize),
          textStyle: MaterialStateProperty.all(
            TextStyle(
              fontSize: 14.sp,
            ),
          ),
          elevation: MaterialStateProperty.all(0),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0.r)
            ),
          ),
        ),
      ),

      iconTheme: IconThemeData(
        size: 45.0,
        color: KColors.greenColor,
      ),
    );
