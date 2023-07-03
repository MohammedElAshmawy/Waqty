import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/settings/presentation/screens/settings_screen.dart';

import '../../../core/utils/app_size.dart';

class SettingBodyScreen extends StatelessWidget {
  const SettingBodyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData=MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SizedBox(
        height: queryData.size.height-settingAppbar(context).preferredSize.height-queryData.padding.top,
        child: SingleChildScrollView(
          child: SizedBox(
            height: queryData.size.height>650?
            queryData.size.height- settingAppbar(context).preferredSize.height-queryData.padding.top:
            queryData.size.height>400? KSize.getProportionateScreenHeight(1100):
            KSize.getProportionateScreenHeight(1500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: KSize.getProportionateScreenHeight(25),),
                appRelatedText(context),
                SizedBox(height: KSize.getProportionateScreenHeight(4),),
                messageUsRow(context),
                separator(context),
                SizedBox(height: KSize.getProportionateScreenHeight(4),),
                allReviewsRow(context),
                separator(context),
                SizedBox(height: KSize.getProportionateScreenHeight(4),),
                giveUsFeedbackRow(context),
                separator(context),
                SizedBox(height: KSize.getProportionateScreenHeight(4),),
                inviteFriendsRow(context),
                separator(context),
                SizedBox(height: KSize.getProportionateScreenHeight(4),),
                writeReviewRow(context),
                separator(context),
                SizedBox(height: KSize.getProportionateScreenHeight(15),),
                otherSettingsText(context),
                accountInfoRow(context),
                separator(context),
                changePasswordRow(context),
                separator(context),
                logOutText(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
