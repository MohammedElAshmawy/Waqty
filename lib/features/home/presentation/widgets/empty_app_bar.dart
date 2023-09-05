import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';

class EmptyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? child;
final bool? isSearch;
  const EmptyAppBar({
    required this.child,
     this.isSearch,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18.r,
          color: KColors.backButtonColor,
        ),
        onPressed: () {
          Navigator.of(context).pop(context);
        },
      ),
      title: child,
      centerTitle: isSearch != null ?true:false,
    );
  }

  @override
  Size get preferredSize =>const  Size.fromHeight(kToolbarHeight);
}

