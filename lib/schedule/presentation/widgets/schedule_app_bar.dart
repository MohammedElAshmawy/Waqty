import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

class ScheduleAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  const ScheduleAppBar({
    Key? key,
    this.height = kToolbarHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      elevation: 0,
      leading: InkWell(
        onTap: () {},
      ),
      title: Text(
        KString.bottomNavigationSchedule,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 16.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
      centerTitle: true,
    );
  }
  @override
  Size get preferredSize => Size.fromHeight(height);
}

