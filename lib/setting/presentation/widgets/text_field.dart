import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';

class customTextField extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final bool writeReview;
  final bool oldPassword;
  final bool newPassword;
  final bool confirmPassword;


  const customTextField({
    required this.formKey,
    required this.controller,
    required this.writeReview,
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
      key:formKey,
      child: TextFormField(
        onFieldSubmitted: (s){
          FocusScope.of(context).unfocus();
        },
        obscureText: oldPassword||newPassword||confirmPassword?true:false,
        controller: controller,
        maxLines:writeReview? 5 : 1,
        keyboardType: keyboardType(writeReview: writeReview),
        style: Theme.of(context).textTheme.headline4!.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
            color: KColors.blackColor),
        cursorColor: KColors.greyColorWithNotOpacityThink,
        decoration: TextFormFieldInputDecoration(context),
        validator: (String? value)=> validatorTextFormField(
          value : value ,
          review: writeReview,
          oldPassword: oldPassword,
          newPassword: newPassword,
          confirmPassword: confirmPassword,
        ),
      ),
    );
  }


  validatorTextFormField({
    required value,
    required bool review,
    required bool oldPassword,
    required bool newPassword,
    required bool confirmPassword}){

    if(review){
      if (value!.isEmpty ) {
        return "please give us feedback";
      }
      return null;
    }
    ///
    else if(oldPassword){
      if(value!.isEmpty){
        return "please type your old password";
      }
      if(value.length<8){
        return "Password not identical";
      }
      return null;
    }
    else if(newPassword){
      if(value.isEmpty){
        return "please type your new password ";
      }
      if(value.length<8){
        return "Password not identical";
      }
      return null;
    }
    else if(confirmPassword){
      if(value!.isEmpty||confirmPassword!=newPassword){
        return "please type your password again";
      }
      if(value.length<8){
        return "Password not identical";
      }
      return null;
    }
  }

  InputDecoration TextFormFieldInputDecoration(BuildContext context) {
    return InputDecoration(
      hintText: hintTextForTextFormField(
        writeReview: writeReview,
        changePassword: oldPassword,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      ),
      focusedErrorBorder: textFormFieldBorder(KColors.errorColor, 14),
      errorBorder:textFormFieldBorder(KColors.errorColor, 14),
      hintStyle:writeReview?
      GoogleFonts.ibmPlexSansKr(
        fontSize: 12.sp,
        // (KSize.screenWidth > 900 && KSize.screenHeight > 550)
        //     ? 15
        //     : KSize.screenWidth > 900
        //     ? KSize.getProportionateScreenHeight(15)
        //     : KSize.screenHeight > 900
        //     ? KSize.getProportionateScreenWidth(15)
        //     : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
        color: KColors.greyColorWithNotOpacityThink,
      ):
      Theme.of(context).textTheme.bodyMedium,
      filled: true,
      fillColor: KColors.whiteColor,
      enabledBorder: textFormFieldBorder(KColors.greyOfWhite, 14.r),
      focusedBorder: textFormFieldBorder(KColors.greyOfWhite, 14.r),
    );
  }


  TextInputType? keyboardType({ required bool writeReview}) {
    if (writeReview) {
      return TextInputType.multiline;
    }return null;
  }

  OutlineInputBorder textFormFieldBorder(Color color, double radius) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: color,
      ),
      borderRadius: BorderRadius.circular(radius),
    );
  }

  String? hintTextForTextFormField({
    required bool writeReview,
    required bool changePassword,
    required bool newPassword,
    required bool confirmPassword}) {

    if (writeReview) {
      return KString.writeReview;
    }
    if(changePassword){
      return KString.typeHere;
    }
    if(newPassword){
      return KString.typeHere;
    }
    if(confirmPassword){
      return KString.typeHere;
    }
    return null;
  }
}