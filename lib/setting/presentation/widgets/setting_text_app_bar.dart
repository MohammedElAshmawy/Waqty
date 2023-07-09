import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';

class SettingTextAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final String? title;
  const SettingTextAppBar({
    Key? key,
    required this.title,
    this.height = kToolbarHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18.r,
          color: KColors.blackColor,
        ),
        onPressed: () {
          Navigator.of(context).pop(context);
        },
      ),
      title: title==null ?null:Text(
        title!,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          fontSize: 20.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}

