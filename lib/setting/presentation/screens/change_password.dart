import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/setting/presentation/controller/setting_states.dart';

import 'package:wqty/setting/presentation/widgets/text_field.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import '../../../setting/presentation/controller/setting_cubit.dart';
import '../../../core/utils/app_size.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    KSize().init(context);
    MediaQueryData queryData=MediaQuery.of(context);
    return Scaffold(
      appBar: changePasswordAppBar(context),
      body:Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.w),
        child: SizedBox(
          height: queryData.size.height-changePasswordAppBar(context).preferredSize.height-queryData.padding.top,
          child: SingleChildScrollView(
            child: SizedBox(
              height: 610.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 25.h,),
                  oldPasswordText(context),
                  SizedBox(height: 16.h),
                  oldPasswordTextField(context),
                  SizedBox(height: 15.h),
                  newPasswordText(context),
                  SizedBox(height: 16.h),
                  newPasswordTextField(context),
                  SizedBox(height: 15.h),
                  confirmPasswordText(context),
                  SizedBox(height: 16.h),
                  confirmPasswordTextField(context),
                  const Spacer(),
                  saveButton(context),
                  SizedBox(height: 15.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  AppBar changePasswordAppBar(BuildContext context){
    return AppBar(
      elevation: 0.0,
      backgroundColor: KColors.backgroundColor,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(
          Icons.arrow_back_ios_outlined,
          size: 22,
          color: KColors.blackColor,
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.only(left: 22.0),
        child: Text(KString.changePassword,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500
          ),
        ),
      ),
    );
  }

  Text oldPasswordText (BuildContext context){
    return Text(KString.oldPassword,
      style: GoogleFonts.ibmPlexSansKr().copyWith(
          fontSize:14.sp,
          fontWeight: FontWeight.w400,
          color: KColors.greyColorWithNotOpacityThink
      ),
    );
  }

  Widget oldPasswordTextField(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return customTextField(
          formKey: SettingCubit.get(context).oldPasswordFromKey,
          controller: SettingCubit.get(context).oldPasswordTextEditingController,
          writeReview: false,
          oldPassword: true,
          confirmPassword: false,
          newPassword: false,
        );
      },
    );
  }

  Text newPasswordText (BuildContext context){
    return Text(KString.newPassword,
      style: GoogleFonts.ibmPlexSansKr().copyWith(
          fontSize:14.sp,
          fontWeight: FontWeight.w400,
          color: KColors.greyColorWithNotOpacityThink
      ),
    );
  }

  Widget newPasswordTextField(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return customTextField(
          formKey: SettingCubit.get(context).newPasswordFromKey,
          controller: SettingCubit.get(context).newPasswordTextEditingController,
          writeReview: false,
          oldPassword: false,
          confirmPassword: false,
          newPassword: true,
        );
      },
    );
  }

  Text confirmPasswordText (BuildContext context){
    return Text(KString.confirmPassword,
      style: GoogleFonts.ibmPlexSansKr().copyWith(
          fontSize:14.sp,
          fontWeight: FontWeight.w400,
          color: KColors.greyColorWithNotOpacityThink
      ),
    );
  }

  Widget confirmPasswordTextField(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return customTextField(
          formKey: SettingCubit.get(context).confirmPasswordFromKey,
          controller: SettingCubit.get(context).confirmPasswordTextEditingController,
          writeReview: false,
          oldPassword: false,
          confirmPassword: true,
          newPassword: false,
        );
      },
    );
  }

  Widget saveButton(BuildContext context){
    return BlocConsumer<SettingCubit,SettingStates>(
      listener: (context,state){},
      builder: (context,state){
        return Center(
          child: Container(
            width:double.infinity,
            height:50.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: KColors.greenColor,
            ),
            child: MaterialButton(
              onPressed: (){
                if(
                    SettingCubit.get(context).oldPasswordFromKey.currentState!.validate() ||
                    SettingCubit.get(context).newPasswordFromKey.currentState!.validate() ||
                    SettingCubit.get(context).confirmPasswordFromKey.currentState!.validate()) {
                  SettingCubit.get(context).updatePassword();
                }
                FocusScope.of(context).unfocus();
                SettingCubit.get(context).oldPasswordFromKey.currentState!.save();
                SettingCubit.get(context).newPasswordFromKey.currentState!.save();
                SettingCubit.get(context).confirmPasswordFromKey.currentState!.save();

              },
              child: Center(
                child: Text(KString.submit,
                  style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize:14.sp,
                      fontWeight: FontWeight.w500,
                      color: KColors.blackColorWithNotOpacity
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
