import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors/app_colors_white_theme.dart';

class AppBarAuthentication extends StatelessWidget
    implements PreferredSizeWidget {
  final double height;

  const AppBarAuthentication({
    Key? key,
    this.height = kToolbarHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0.0,
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(
          Icons.arrow_back_ios_outlined,
          size: 18.r,
          color: KColors.blackColor,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
