import 'package:flutter/material.dart';

class KSize {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late Orientation orientation;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenHeight = _mediaQueryData.size.height;
    screenWidth = _mediaQueryData.size.width;
    orientation = _mediaQueryData.orientation;
  }

  static double getProportionateScreenHeight(double inputHeight) {
    return (inputHeight / 812) * KSize.screenHeight;
  }

 static double getProportionateScreenWidth(double inputWidth) {
    return (inputWidth / 375) *  KSize.screenWidth;
  }

}



