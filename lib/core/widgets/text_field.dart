import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/app_constant.dart';

class TextFieldWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final EnumTextField enumTextField;
  final TextEditingController? controller;
  final bool obscureText;
  final Function? functionVisibility;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final String? passwordToConfirm;
  final bool isCircularBoarder;

  const TextFieldWidget({
    required this.formKey,
    required this.enumTextField,
    required this.isCircularBoarder,
    this.controller,
    this.passwordToConfirm,
    this.obscureText = false,
    this.functionVisibility,
    this.focusNode,
    this.nextFocusNode,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: TextFormField(
        maxLines: enumTextField == EnumTextField.writeReview ? 8 : 1,
        textInputAction: enumTextField == EnumTextField.verifyCode
            ? focusNode != null && nextFocusNode != null
                ? TextInputAction.next
                : TextInputAction.done
            : TextInputAction.done,
        focusNode: enumTextField == EnumTextField.verifyCode ? focusNode : null,
        onFieldSubmitted: (value) {
          if (enumTextField == EnumTextField.verifyCode) {
            FocusScope.of(context).requestFocus(nextFocusNode);
          }
        },
        inputFormatters: enumTextField == EnumTextField.verifyCode
            ? [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly,
              ]
            : null,
        textAlign: enumTextField == EnumTextField.verifyCode
            ? TextAlign.center
            : TextAlign.start,
        enableSuggestions: true,
        readOnly: enumTextField == EnumTextField.stateCode,
        controller: controller,
        keyboardType: keyboardType(enumTextField),
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize: 14.sp,
            ),
        obscureText: enumTextField == EnumTextField.password ||
                enumTextField == EnumTextField.confirmPasswordAuth||
        enumTextField==EnumTextField.oldPassword||
        enumTextField==EnumTextField.newPassword||
        enumTextField==EnumTextField.confirmPasswordSetting
            ? obscureText
            : false,
        cursorColor: KColors.greyColorWithNotOpacityThink,
        decoration: textFormFieldInputDecoration(context),
        onChanged: (String value){
          SettingCubit.get(context).changeState();
        },
        validator: (String? value) => validatorTextFormField(
          value: value,
          enumTextField: enumTextField,
        ),
      ),
    );
  }

  validatorTextFormField({
    required value,
    required EnumTextField enumTextField,
  }) {
    if (enumTextField == EnumTextField.phone) {
      if (value!.isEmpty || (value.length != 11 && value.length != 10)) {
        return AppStrings.validateTextFieldPhone;
      }
      return null;
    } else if (enumTextField == EnumTextField.password ||enumTextField == EnumTextField.oldPassword) {
      if (value!.isEmpty || value.length < 8) {
        return AppStrings.validateTextFieldPassword;
      }
      return null;
    } else if ((enumTextField == EnumTextField.confirmPasswordAuth)|| (enumTextField == EnumTextField.confirmPasswordSetting)) {
      if (value!.isEmpty || value != passwordToConfirm || value.length < 8) {
        return AppStrings.validateTextFieldConfirmPassword;
      }
      return null;
    } else if (enumTextField == EnumTextField.firstName) {
      if (value!.isEmpty) {
        return AppStrings.validateTextFieldFirstName;
      }
      return null;
    } else if (enumTextField == EnumTextField.lastName) {
      if (value!.isEmpty) {
        return AppStrings.validateTextFieldLastName;
      }
      return null;
    } else if (enumTextField == EnumTextField.email) {
      if (value!.isEmpty || !value!.toString().contains("@")) {
        return AppStrings.validateTextFieldEmail;
      }
      return null;
    } else if (enumTextField == EnumTextField.stateCode) {
      if (value!.isEmpty || value!.length != 1) {
        return AppStrings.validateTextFieldCode;
      }
      return null;
    } else if (enumTextField == EnumTextField.writeReview) {
      if (value!.isEmpty) {
        return AppStrings.validateTextFieldReview;
      }
      return null;
    } else if (enumTextField == EnumTextField.name) {
      if (value!.isEmpty) {
        return AppStrings.validateTextFieldName;
      }
      return null;
    } else if (enumTextField == EnumTextField.age) {
      if (value!.isEmpty) {
        return AppStrings.validateTextFieldAge;
      }
      return null;
    } else if (enumTextField == EnumTextField.oldPassword) {
      if (value!.isEmpty||value.length<8) {
        return "";
      }
      else if (enumTextField==EnumTextField.newPassword){
        if (value!.isEmpty||value.length<8) {
          return AppStrings.validateTextFieldConfirmPassword;
        }
      }
    } else {}
  }

  InputDecoration textFormFieldInputDecoration(BuildContext context) {
    return InputDecoration(
      counterText: "",
      hintText:
          isCircularBoarder ? hintTextForTextFormField(enumTextField) : null,
      labelText:
          isCircularBoarder ? null : hintTextForTextFormField(enumTextField),
      labelStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 14.sp,
            color: KColors.greyColorWithNotOpacityThink,
          ),
      hintStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
        color: KColors.greyColorWithNotOpacityThink,
        fontSize: 14.sp,
      ),
      contentPadding: EdgeInsets.symmetric(
          horizontal: 10.w,
          vertical: enumTextField == EnumTextField.writeReview ? 20.h : 5.h),
      filled: true,
      fillColor: isCircularBoarder?KColors.whiteColor:KColors.backgroundColor,
     ///
      ///
      ///
      enabledBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.greyOfWhite, 14.r)
          : textFormFieldBorder(KColors.blackColor),
      focusedBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.greyOfWhite, 14.r)
          : textFormFieldBorder(KColors.blackColor),
      focusedErrorBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.errorColor, 14.r)
          : textFormFieldBorder(KColors.errorColor),
      errorBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.errorColor, 14.r)
          : textFormFieldBorder(KColors.errorColor),
      suffixIcon: suffixIcon(),
      prefix: !isCircularBoarder && enumTextField == EnumTextField.phone ?prefixIcon(context):null,
    );
  }

  Row prefixIcon(BuildContext context){
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "+20 ",
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(
            fontSize: 14.sp,
            color: KColors.blackColor,
          ),
        ),
        Icon(
          Icons.arrow_drop_down,
          size: 13.r,
          color: KColors.blackColor,
        ),
      ],
    );
  }

  IconButton? suffixIcon() {
    return enumTextField == EnumTextField.password ||
            enumTextField == EnumTextField.confirmPasswordAuth||
        enumTextField == EnumTextField.oldPassword||
        enumTextField == EnumTextField.newPassword||
        enumTextField == EnumTextField.confirmPasswordSetting
        ? IconButton(
            splashColor: KColors.whiteColor,
            onPressed: () => functionVisibility!(),
            icon: Icon(
              obscureText ? Icons.visibility : Icons.visibility_off,
              color: KColors.blackColor,
              size: 20.r,
            ),
          )
        : null;
  }

  TextInputType keyboardType(EnumTextField enumTextField) {
    if (enumTextField == EnumTextField.phone) {
      return TextInputType.phone;
    } else if (enumTextField == EnumTextField.password) {
      return TextInputType.visiblePassword;
    } else if (enumTextField == EnumTextField.confirmPasswordAuth || enumTextField == EnumTextField.confirmPasswordSetting) {
      return TextInputType.visiblePassword;
    } else if (enumTextField == EnumTextField.firstName) {
      return TextInputType.name;
    } else if (enumTextField == EnumTextField.lastName) {
      return TextInputType.name;
    } else if (enumTextField == EnumTextField.email) {
      return TextInputType.emailAddress;
    } else if (enumTextField == EnumTextField.stateCode) {
      return TextInputType.phone;
    } else if (enumTextField == EnumTextField.verifyCode) {
      return TextInputType.number;
    } else if (enumTextField == EnumTextField.writeReview) {
      return TextInputType.text;
    } else if (enumTextField == EnumTextField.name) {
      return TextInputType.name;
    } else if (enumTextField == EnumTextField.age) {
      return TextInputType.number;
    }
    else if (enumTextField==EnumTextField.oldPassword){
      return TextInputType.visiblePassword;
    }
    else {
      return TextInputType.name;
    }
  }

  OutlineInputBorder textFormFieldCircularBorder(Color color, double radius) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: color,
      ),
      borderRadius: BorderRadius.circular(radius),
    );
  }

  UnderlineInputBorder textFormFieldBorder(Color color) {
    return UnderlineInputBorder(
        borderSide: BorderSide(
      color: color.withOpacity(.12),
    ));
  }

  String hintTextForTextFormField(EnumTextField enumTextField) {
    if (enumTextField == EnumTextField.phone) {
      if(isCircularBoarder){
        return AppStrings.registerFormFieldPhone;
      }else{
        return AppStrings.confirmAppointmentPhoneNumber;
      }
    } else if (enumTextField == EnumTextField.password) {
      return AppStrings.registerFormFieldPassword;
    } else if (enumTextField == EnumTextField.confirmPasswordAuth) {
      return AppStrings.confirmPassword;
    } else if (enumTextField == EnumTextField.oldPassword ||
        enumTextField == EnumTextField.newPassword ||
        enumTextField == EnumTextField.confirmPasswordSetting) {
      return AppStrings.typeHere;
    } else if (enumTextField == EnumTextField.firstName) {
      return AppStrings.registerFormFieldFirstName;
    } else if (enumTextField == EnumTextField.lastName) {
      return AppStrings.registerFormFieldLastName;
    } else if (enumTextField == EnumTextField.email) {
      return AppStrings.registerFormFieldEmail;
    } else if (enumTextField == EnumTextField.stateCode) {
      return AppStrings.registerFormFieldCode;
    } else if (enumTextField == EnumTextField.verifyCode) {
      return AppStrings.underScore;
    } else if (enumTextField == EnumTextField.writeReview) {
      return AppStrings.writeReviewsHintControllerText;
    } else if (enumTextField == EnumTextField.name) {
      return AppStrings.confirmAppointmentName;
    } else if (enumTextField == EnumTextField.age) {
      return AppStrings.confirmAppointmentAge;
    }
    else if (enumTextField==EnumTextField.oldPassword){
      return AppStrings.typeHere;
    }
    else {
      return "";
    }
  }
}
