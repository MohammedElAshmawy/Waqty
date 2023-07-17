import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:awesome_bottom_bar/widgets/inspired/inspired.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/bottom_nav_bar_state.dart';
import 'package:wqty/features/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';

///
///
///
///


class BottomNavigationScreen extends StatelessWidget {
  const BottomNavigationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return BlocConsumer<BottomNavBarCubit, BottomNavBarState>(
      buildWhen: (previous, current) {
        return current is OnBottomNavBarChangedState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return WillPopScope(
          onWillPop: () async {
            if (BottomNavBarCubit.get(context).currentIndex != 0) {
              BottomNavBarCubit.get(context).changeIndex(0);
              return false;
            }
            return true;
          },
          child: Scaffold(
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
              height: 40.h,
              elevation: 5,
              iconSize: 25.0.r,
              titleStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 10.sp,
                  ),
              onTap: (int index) {
                print(CacheHelper.getStringDataFromShared("token")??"jkjkjk");
                print(CacheHelper.getStringDataFromShared("name")??"jkjkjk");
                print(CacheHelper.getStringDataFromShared("image")??"jkjkjk");
                if(MyConnectivity.isOnline()){
                  if(index ==0 ){
                    HomeCubit.get(context).getCategories();
                    HomeCubit.get(context).lastAppointment();
                    HomeCubit.get(context).getPopularProviders();
                    SettingCubit.get(context).getAccountInfo();
                  }if(index ==1 ){
                    ScheduleCubit.get(context).changeStateOfAppointment(0);
                    ScheduleCubit.get(context).getAllSchedules();
                  }if(index ==2 ){
                    NearbyCubit.get(context).searchTextController.clear();
                  }if(index ==3){
                    SettingCubit.get(context).getAccountInfo();
                  }
                  BottomNavBarCubit.get(context).changeIndex(index);
                }else{
                  KConstant.toast(AppStrings.errorToast);
                }

              },
              chipStyle: ChipStyle(
                  convexBridge: true,
                  background: KColors.blackColorWithNotOpacity),
              itemStyle: ItemStyle.circle,
              animated: true,
            ),


          ),
        );
      },
    );
  }
}
