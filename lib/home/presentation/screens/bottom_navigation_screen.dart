import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:awesome_bottom_bar/widgets/inspired/inspired.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/home/presentation/controller/cuibit/bottom_nav_bar_cubit.dart';
import 'package:wqty/home/presentation/controller/state/bottom_nav_bar_state.dart';
///
///
///
///
class BottomNavigationScreen extends StatelessWidget {
  const BottomNavigationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(MediaQuery.of(context).size.width);
    ToastContext().init(context);
    return BlocConsumer<BottomNavBarCubit, BottomNavBarState>(
      buildWhen: (previous, current) {
        return current is OnBottomNavBarChangedState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: KColors.backgroundColor,
          appBar: KConstant.bottomNavBarAppBarList[
              BottomNavBarCubit.get(context).currentIndex],
          body: KConstant.bottomNavBarBodyList[
              BottomNavBarCubit.get(context).currentIndex],

          bottomNavigationBar: BottomBarInspiredInside(
            items: KConstant.bottomNavBarItemsList,
            backgroundColor: KColors.backgroundColor,
            color: KColors.greyColorAndOpacity,
            colorSelected: KColors.whiteColor,
            indexSelected: BottomNavBarCubit.get(context).currentIndex,
            height: 50.h,
            elevation: 5,
            iconSize: 25.0.r,
            titleStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 10.sp,
                ),
            onTap: (int index) {
              BottomNavBarCubit.get(context).changeIndex(index);
            },
            chipStyle: ChipStyle(
                convexBridge: true,
                background: KColors.blackColorWithNotOpacity),
            itemStyle: ItemStyle.circle,
            animated: true,
          ),

          // MotionTabBar(
          //   initialSelectedTab: KString.bottomNavigationHome,
          //   labels: KConstant.bottomNavBarLabelsList,
          //   icons: KConstant.bottomNavBarIconsList,
          //   tabSize: 60.r,
          //   tabBarColor: Colors.white,
          //   textStyle: Theme.of(context).textTheme.displayMedium!.copyWith(fontSize: 10.sp, color: KColors.blackColorWithNotOpacity),
          //   tabIconColor: KColors.greyColorAndOpacity,
          //   tabSelectedColor: KColors.blackColorWithNotOpacity,
          //   tabIconSelectedColor: KColors.whiteColor,
          //   tabIconSize: 25.0.r,
          //   tabIconSelectedSize: 30.0.r,
          //   onTabItemSelected: (int value) {
          //     // print(value);
          //     BottomNavBarCubit.get(context).changeIndex(value);
          //   },
          // ),
        );
      },
    );
  }
}
