import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';


ThemeData themeData() =>
    ThemeData(
      fontFamily: "Inter",
      useMaterial3: true,
      textTheme: const TextTheme(
        displayLarge:  TextStyle(
          fontFamily: "Inter",
          fontWeight: FontWeight.bold,
        ),
        displayMedium:  TextStyle(
          fontFamily: "Inter",
          fontWeight: FontWeight.w500,
        ),
        headlineMedium:  TextStyle(
          fontFamily: "Inter",
          fontWeight: FontWeight.w400,
        ),
        headlineLarge:  TextStyle(
          fontFamily: "Inter",
          fontWeight: FontWeight.w600,
        ),
      ),


      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(KColors.greenColor),
          foregroundColor: MaterialStateProperty.all(KColors.blackColorWithNotOpacity),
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
