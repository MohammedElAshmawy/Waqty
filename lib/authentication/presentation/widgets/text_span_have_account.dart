import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:wqty/core/utils/app_size.dart';
import '../../../core/theme/app_colors/app_colors_white_theme.dart';

class TextSpanHaveAccount extends StatelessWidget {
  final String baseText;
  final String otherText;
  final Function onPressed;
   const TextSpanHaveAccount({
    Key? key,
    required this.baseText,
    required this.otherText,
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
      text: otherText,
      style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(15),
            color: KColors.blackColorWithNotOpacity,
          ),
      recognizer: TapGestureRecognizer()
        ..onTap = () =>onPressed(),
    );
  }

  TextSpan textSpanHaveAccount(BuildContext context) {
    return TextSpan(
      text: baseText,
      style: Theme.of(context)
          .textTheme
          .headlineMedium!
          .copyWith(
        color: KColors.greyColorWithNotOpacityThink,
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(15),
          ),
    );
  }
}
