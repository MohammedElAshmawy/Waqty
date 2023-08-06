import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class ButtonHome extends StatelessWidget {
  final String state;
  final Widget child;
  final Function onPressed;

  const ButtonHome({
    Key? key,
    required this.state,
    required this.child,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: ElevatedButton(
        style: state == AppStrings.onLoadingState
            ? Theme.of(context).elevatedButtonTheme.style!.copyWith(
                  backgroundColor:
                      MaterialStateProperty.all(KColors.greenWithOpacityColor),
                )
            : Theme.of(context).elevatedButtonTheme.style,
        onPressed: () => onPressed(),
        child: child,
      ),
    );
  }
}
