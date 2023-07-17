import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/features/authentication/presentation/screens/boarding_screen.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/features/setting/presentation/controller/setting_states.dart';
import 'package:wqty/features/setting/presentation/screens/account_info_screen.dart';
import 'package:wqty/features/setting/presentation/screens/app_reviews_screen.dart';
import 'package:wqty/features/setting/presentation/screens/change_password_screen.dart';
import 'package:wqty/features/setting/presentation/screens/feedback_screen.dart';


class SettingBodyScreen extends StatelessWidget {
  const SettingBodyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h,),
            settingHeaderText(context,AppStrings.appRelated),
            SizedBox(height: 20.h,),
            settingPropertiesRow(context,AppStrings.allReviews,(){
              if(MyConnectivity.isOnline()){
                SettingCubit.get(context).getReviewData();
                KConstant.navigateToNextScreen(context, const AppReviewsScreen());
              }else{
                KConstant.toast(AppStrings.errorToast);
              }

            }),
            SizedBox(height: 10.h,),
            separator(context),
            SizedBox(height: 10.h,),
            settingPropertiesRow(context,AppStrings.giveUsFeedback,(){
              SettingCubit.get(context).clearFeedBack();
             KConstant.navigateToNextScreen(context,const FeedbackScreen());
            }),
            SizedBox(height: 10.h,),
            separator(context),
            // SizedBox(height: 10.h,),
            // settingPropertiesRow(context,KString.writeReview,(){
            // }),
            // SizedBox(height: 10.h,),
            // separator(context),
            SizedBox(height: 20.h,),
            settingHeaderText(context,AppStrings.otherSettings),
            SizedBox(height: 20.h,),
            settingPropertiesRow(context,AppStrings.accountInfo,(){
              if(MyConnectivity.isOnline()){
                SettingCubit.get(context).clearProfileData();
                SettingCubit.get(context).getAccountInfo();
                KConstant.navigateToNextScreen(context,const AccountInfoScreen());
              }else{
                KConstant.toast(AppStrings.errorToast);
              }

            }),
            SizedBox(height: 10.h,),
            separator(context),
            SizedBox(height: 10.h,),
            settingPropertiesRow(context,
                AppStrings.changePassword,(){
              SettingCubit.get(context).clearUpdatePasswordData();
                  KConstant.navigateToNextScreen(context,const ChangePasswordScreen());
                }),
            SizedBox(height: 10.h,),
            separator(context),
            SizedBox(height: 20.h,),
            logOutText(context),
          ],
        ),
      ),
    );
  }

  Text settingHeaderText(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
          fontSize: 14.sp, color: KColors.greyColorWithNotOpacityThink,
      ),
    );
  }

  Widget settingPropertiesRow(
      BuildContext context, String text, Function function) {
    return InkWell(
      onTap: () {
        function();
      },
      child: Row(
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 16.sp,
                  color: KColors.babyDarkColor,
                ),
          ),
          const Spacer(),
          Icon(
            Icons.arrow_forward_ios_outlined,
            size: 14.r,
            color: KColors.greyColorWithNotOpacityThink,
          ),
        ],
      ),
    );
  }

  Widget logOutText (BuildContext context){
    return BlocConsumer<SettingCubit,SettingStates>(
      listener: (context,state){},
      builder: (context,state){
        return TextButton(
          onPressed: (){
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const BoardingScreen()),
                    (route) => false);
            CacheHelper.removeDataFromShared("token");
            CacheHelper.removeDataFromShared("name");
            CacheHelper.removeDataFromShared("image");
            KConstant.userName="";

            BottomNavBarCubit.get(context).changeIndex(0);

          },
          child: Text(
            AppStrings.logout,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.redColor
            ),
          ),
        );
      },
    );
  }

  Widget separator (BuildContext context){
    return Divider(
      color: KColors.greyOfWhite,
    );
  }
}
