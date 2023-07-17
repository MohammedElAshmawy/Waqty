import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/bottom_nav_bar_state.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/features/setting/presentation/screens/account_info_screen.dart';

class AppBarHome extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  const AppBarHome({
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
      leading: IconButton(
        icon: Icon(
          Icons.notifications,
          size: 25.r,
          color: KColors.blackColorWithNotOpacity,
        ),
        onPressed: () {
          ///
          ///
          // KConstant.navigateToNextScreen(context, const NotificationScreen());

        },
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 5.h,),
          chooseLocationWidget(context),
          showLocationWidget(context),
        ],
      ),
      actions: [
        providerImageWidget(context),
        SizedBox(width: 18.w),
      ],
      centerTitle: true,
    );
  }

  Widget chooseLocationWidget(BuildContext context) {

    return MediaQuery.of(context).size.width < 160
        ? SizedBox(
            width: 50.w,
            child: FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.homeAppBarLocationText,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontSize: 12.sp,
                          color: KColors.greyColorWithNotOpacityThink,
                        ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: KColors.blackColorWithOpacity,
                    size: 20.r,
                  ),
                ],
              ),
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppStrings.homeAppBarLocationText,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontSize: 12.sp,
                      color: KColors.greyColorWithNotOpacityThink,
                    ),
              ),
              SizedBox(
                width: 5.w,
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: KColors.blackColorWithOpacity,
                size: 20.r,
              ),
            ],
          );
  }

  Widget showLocationWidget(BuildContext context) {
    return MediaQuery.of(context).size.width < 150
        ? SizedBox(
            width: 112.w,
            child: Text(
                AppStrings.address,
                overflow:TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 20.sp,
                    color: KColors.blackColorWithNotOpacity,
                  ),
            ),
          )
        : Text(
      AppStrings.address,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 20.sp,
                  color: KColors.blackColorWithNotOpacity,
                ),
          );
  }

  InkWell providerImageWidget(BuildContext context) {
    return InkWell(
      onTap: (){
        if(MyConnectivity.isOnline()){
          SettingCubit.get(context).clearProfileData();
          SettingCubit.get(context).getAccountInfo();
          KConstant.navigateToNextScreen(context,const AccountInfoScreen());
        }else{
          KConstant.toast(AppStrings.errorToast);
        }
      },
      child: BlocConsumer<BottomNavBarCubit, BottomNavBarState>(
        buildWhen: (previous, current) {
          return current is OnBottomNavBarChangedState;
        },
        listener: (context, state) {},
        builder: (context, state) {
          return Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
                color: KColors.greyColorWithNoOpacity.withOpacity(.5),
                borderRadius: BorderRadius.circular(20.r),
                image: CacheHelper.getStringDataFromShared("image") == null
                    ? null
                    : DecorationImage(
                        image: NetworkImage(
                          CacheHelper.getStringDataFromShared("image")!,
                        ),
                        fit: BoxFit.fitWidth,
                      )),
          );
        },
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}

