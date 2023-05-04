import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';

class KStyles {
  static TextStyle headline1 = GoogleFonts.inter(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      color: KColors.blackColorWithNotOpacity,
    ),
  );
  static TextStyle headline2 = GoogleFonts.inter(
    textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: KColors.blackColorMediumSize),
  );
  static TextStyle headline3 = GoogleFonts.inter(
    textStyle: TextStyle(
        fontWeight: FontWeight.w300,
        color: KColors.greyColorWithNoOpacity),
  );
}
