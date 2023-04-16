import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors/app_colors_white_theme.dart';
class TextSpanHaveAccount extends StatelessWidget {
  final bool boarding;
  final String haveAccount;
  final String signInOrRegister;
  final Function onPressed;
   TextSpanHaveAccount({
    Key? key,
    required this.boarding,
    required this.haveAccount,
    required this.signInOrRegister,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(children: [
          textSpanHaveAccount(context),
          textSpanSignIn(context),
        ]),
      ),
    );
  }
  TextSpan textSpanSignIn(BuildContext context) {
    return TextSpan(
      text: signInOrRegister,
      style: Theme.of(context).textTheme.headline4!.copyWith(
          fontSize: boarding? 14 : 16,
          color:boarding? KColors.greenColor : KColors.blackColorWithNotOpacity,
          fontWeight: boarding ? FontWeight.w400:FontWeight.w500),
      recognizer: TapGestureRecognizer()
        ..onTap = () =>onPressed(),
    );
  }

  TextSpan textSpanHaveAccount(BuildContext context) {
    return TextSpan(
      text: haveAccount,
      style: Theme.of(context)
          .textTheme
          .headline4!
          .copyWith(
          fontSize: boarding? 14 : 16,
          fontWeight: FontWeight.w400),
    );
  }
}
