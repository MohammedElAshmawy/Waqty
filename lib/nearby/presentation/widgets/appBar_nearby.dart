import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_strings.dart';

import '../../../core/theme/app_colors/app_colors_white_theme.dart';

class AppBarNearby extends StatelessWidget implements PreferredSizeWidget {
  final double height;

  const AppBarNearby({
    Key? key,
     this.height =kToolbarHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      elevation: 0.0,
      leading: Padding(
        padding:  EdgeInsets.only(left: 20.0.w),
        child: Icon(
          Icons.location_on,
          size: 30.r,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
      title: Text(
        KString.address,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 15.sp,
          color: KColors.greyColorWithNotOpacityThink,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.notifications,
            size: 25.r,
            color: KColors.blackColorWithNotOpacity,
          ),
          onPressed: () {
            ///
          },
        ),
        SizedBox(width: 10.w,),
      ],
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
