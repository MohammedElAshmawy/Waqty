import 'package:flutter/material.dart';
import 'package:wqty/core/utils/app_styles_white.dart';

import '../app_colors/app_colors_white_theme.dart';

ThemeData themeData() =>
    ThemeData(
      // useMaterial3: true,
      textTheme: TextTheme(
        displayLarge:KStyles.bold,
        displayMedium:KStyles.medium,
        // displaySmall:KStyles.regular,
        headlineMedium: KStyles.regular,
        headlineLarge: KStyles.semiBold,
        ///
      //   headline1: GoogleFonts.inter(
      //     textStyle: TextStyle(
      //       fontSize: 18,
      //       fontWeight: FontWeight.normal,
      //       color: KColors.greyColorWithNoOpacity,
      //     ),
      //   ),
      //   // headline2: KStyles.headline1,
      //   headline2: GoogleFonts.inter(
      //     textStyle: TextStyle(
      //       fontSize: 30,
      //       fontWeight: FontWeight.bold,
      //       color: KColors.blackColorWithNotOpacity,
      //     ),
      //   ),
      //   headline3: GoogleFonts.inter(
      //     textStyle: TextStyle(
      //         fontSize: 16,
      //         fontWeight: FontWeight.w500,
      //         color: KColors.blackColorMediumSize),
      //   ),
      //   headline4: GoogleFonts.inter(
      //     textStyle: TextStyle(
      //         fontSize: 14,
      //         fontWeight: FontWeight.w400,
      //         color: KColors.greyColorWithNotOpacityThink),
      //   ),
      //   headline5: GoogleFonts.inter(
      //     textStyle: TextStyle(
      //         fontSize: 11,
      //         color: KColors.forgetPasswordColor,
      //         fontWeight: FontWeight.w400,
      //         decoration: TextDecoration.underline,
      //         ),
      //   ),
      //   subtitle1: GoogleFonts.inter(
      //     fontSize: 26,
      //     color: KColors.blackColorWithNotOpacity,
      //     fontWeight: FontWeight.w600,
      //   ),
      //   subtitle2: GoogleFonts.inter(
      //     fontSize: 24,
      //     color: KColors.blackColorWithNotOpacity,
      //     fontWeight: FontWeight.w400,
      //   ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(KColors.greenColor),
          foregroundColor: MaterialStateProperty.all(KColors.blackColorWithNotOpacity),
          side: MaterialStateProperty.all(
            const BorderSide(color: Colors.white, width: 0)),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          ),
          textStyle: MaterialStateProperty.all(
           const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),

      iconTheme: IconThemeData(
        size: 45.0,
        color: KColors.greenColor,
      ),
    );
