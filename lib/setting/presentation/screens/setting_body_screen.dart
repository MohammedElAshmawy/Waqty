import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/setting/presentation/screens/account_info_screen.dart';
import 'package:wqty/setting/presentation/screens/change_password.dart';
import 'package:wqty/setting/presentation/screens/feedback_screen.dart';


class SettingBodyScreen extends StatelessWidget {
  const SettingBodyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SingleChildScrollView(
        child: SizedBox(
          height: 600,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h,),
              settingHeaderText(context,KString.appRelated),
              SizedBox(height: 20.h,),
              settingPropertiesRow(context,KString.messageUs,(){
                print("Message us");
              }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height:10.h,),
              settingPropertiesRow(context,KString.allReviews,(){
                print("Message us");
              }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height: 10.h,),
              settingPropertiesRow(context,KString.giveUsFeedback,(){
               KConstant.navigateToNextScreen(context,const FeedbackScreen());
              }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height: 10.h,),
              settingPropertiesRow(context,KString.inviteFriends,(){
                print("Message us");
              }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height: 10.h,),
              settingPropertiesRow(context,KString.writeReview,(){
                print("Message us");
              }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height: 20.h,),
              settingHeaderText(context,KString.otherSettings),
              SizedBox(height: 20.h,),
              settingPropertiesRow(context,KString.accountInfo,(){
                SettingCubit.get(context).getAccountInfo();
                KConstant.navigateToNextScreen(context,const AccountInfoScreen());
              }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height: 10.h,),
              settingPropertiesRow(context,
                  KString.changePassword,(){
                    KConstant.navigateToNextScreen(context,const ChangePasswordScreen());
                  }),
              SizedBox(height: 10.h,),
              separator(context),
              SizedBox(height: 20.h,),
              logOutText(context),
            ],
          ),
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

  TextButton logOutText (BuildContext context){
    return TextButton(
      onPressed: (){
        ///
        ///
        ///
        ///
      },
      child: Text(
        KString.logout,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.redColor
        ),
      ),
    );
  }

  Widget separator (BuildContext context){
    return Divider(
      color: KColors.greyOfWhite,
    );
  }
}
