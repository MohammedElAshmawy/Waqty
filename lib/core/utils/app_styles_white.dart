import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';

class KStyles {
  static TextStyle bold = GoogleFonts.inter(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      color: KColors.blackColorWithNotOpacity,
    ),
  );
  static TextStyle semiBold = GoogleFonts.inter(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      color: KColors.blackColorWithNotOpacity,
    ),
  );
  static TextStyle medium = GoogleFonts.inter(
    textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: KColors.blackColorWithNotOpacity,
    ),
  );

  // static TextStyle regular = GoogleFonts.inter(
  //   textStyle:  TextStyle(
  //     color: KColors.greyColorWithNoOpacity,
  //       fontWeight: FontWeight.w300,
  //   ),
  // );
  static TextStyle regular = GoogleFonts.inter(
    textStyle: TextStyle(
        fontWeight: FontWeight.w400,
        color: KColors.startColorBlack,
    ),
  );



  // headline4: GoogleFonts.inter(
  //   textStyle: TextStyle(
  //       fontSize: 14,
  //       fontWeight: FontWeight.w400,
  //       color: KColors.greyColorWithNotOpacityThink),
  // ),


}
