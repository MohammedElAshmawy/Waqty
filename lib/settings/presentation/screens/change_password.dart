import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Settings/presentation/controller/setting_Cubit.dart';
import 'package:wqty/Settings/presentation/controller/setting_States.dart';
import 'package:wqty/Settings/presentation/widgets/text_field.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class changePasswordScreen extends StatelessWidget {
  const changePasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      appBar: changePasswordAppBar(context),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 44,),
            oldPasswordText(context),
            SizedBox(height: 16,),
            oldPasswordTextField(context),
            SizedBox(height: 15,),
            newPasswordText(context),
            SizedBox(height: 16,),
            newPasswordTextField(context),
            SizedBox(height: 15,),
            confirmPasswordText(context),
            SizedBox(height: 16,),
            confirmPasswordTextField(context),
            SizedBox(height: 200,),
            saveButton(context),
          ],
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
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: KColors.greyColorWithNotOpacityThink
      ),
    );
  }

  Widget oldPasswordTextField(BuildContext context) {
    return BlocConsumer<settingCubit, settingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return customTextField(
          formKey: settingCubit.get(context).oldPasswordFromKey,
          controller: settingCubit.get(context).oldPasswordTextEditingController,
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
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: KColors.greyColorWithNotOpacityThink
      ),
    );
  }

  Widget newPasswordTextField(BuildContext context) {
    return BlocConsumer<settingCubit, settingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return customTextField(
          formKey: settingCubit.get(context).newPasswordFromKey,
          controller: settingCubit.get(context).newPasswordTextEditingController,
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
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: KColors.greyColorWithNotOpacityThink
      ),
    );
  }

  Widget confirmPasswordTextField(BuildContext context) {
    return BlocConsumer<settingCubit, settingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return customTextField(
          formKey: settingCubit.get(context).confirmPasswordFromKey,
          controller: settingCubit.get(context).confirmPasswordTextEditingController,
          writeReview: false,
          oldPassword: false,
          confirmPassword: true,
          newPassword: false,
        );
      },
    );
  }

  Widget saveButton(BuildContext context){
    return Center(
      child: Container(
        width: 310,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: KColors.greenColor,
        ),
        child: MaterialButton(
          onPressed: (){
            settingCubit.get(context).oldPasswordFromKey.currentState!.validate();
            settingCubit.get(context).newPasswordFromKey.currentState!.validate();
            settingCubit.get(context).confirmPasswordFromKey.currentState!.validate();
            if(
            settingCubit.get(context).oldPasswordFromKey.currentState!.validate() ||
            !settingCubit.get(context).newPasswordFromKey.currentState!.validate() ||
            !settingCubit.get(context).confirmPasswordFromKey.currentState!.validate()){
             print("validated Successfully");
             settingCubit.get(context).updatePassword();
            };
            FocusScope.of(context).unfocus();
            settingCubit.get(context).oldPasswordFromKey.currentState!.save();
            settingCubit.get(context).newPasswordFromKey.currentState!.save();
            settingCubit.get(context).confirmPasswordFromKey.currentState!.save();

          },
          child: Center(
            child: Text(KString.submit,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: KColors.blackColorWithNotOpacity
              ),
            ),
          ),
        ),
      ),
    );
  }
}
