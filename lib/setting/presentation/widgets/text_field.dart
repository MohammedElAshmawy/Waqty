import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/setting/presentation/controller/setting_cubit.dart';

class AccountInformationTextField extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final EnumTextField enumTextField;
  final TextEditingController? controller;
  final String hintText;

  const AccountInformationTextField({
    required this.formKey,
    required this.enumTextField,
    required this.controller,
    required this.hintText,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
        key: formKey,
        child: TextFormField(
          textAlign: TextAlign.right,
          controller: controller,
          maxLines: 1,
          enableSuggestions: true,
          keyboardType: keyboardType(enumTextField),
          cursorColor: KColors.greyColorWithNotOpacityThink,
          validator: (String? value) => validatorTextFormField(
            value: value,
            enumTextField: enumTextField,
          ),
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 16.sp, color: KColors.blackColorWithNotOpacity),
          decoration: InputDecoration(
            enabled: true,
            enabledBorder: borderTextField(),
            focusedBorder: borderTextField(),
            focusedErrorBorder: borderTextField(),
            errorBorder: borderTextField(),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            filled: true,
            fillColor: KColors.backgroundColor,
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 16.sp, color: KColors.blackColorWithNotOpacity),
          ),
          onChanged: (String value){
            SettingCubit.get(context).changeState();
          },
        ));
  }

  UnderlineInputBorder borderTextField() {
    return UnderlineInputBorder(
      borderSide: BorderSide(color: KColors.greyOfWhite),
    );
  }

  TextInputType keyboardType(EnumTextField enumTextField) {
    if (enumTextField == EnumTextField.phone) {
      return TextInputType.phone;
    } else if (enumTextField == EnumTextField.email) {
      return TextInputType.emailAddress;
    } else if (enumTextField == EnumTextField.name) {
      return TextInputType.name;
    } else {
      return TextInputType.name;
    }
  }

  validatorTextFormField({
    required value,
    required EnumTextField enumTextField,
  }) {
    if (enumTextField == EnumTextField.phone) {
      if ((value.length != 0) && (value.length != 11 && value.length != 10)) {
        return "Enter right Phone";
      }
      return null;
    } else if (enumTextField == EnumTextField.email) {
      if ((value.length != 0) && !value!.toString().contains("@")) {
        return "Enter Valid Email";
      }
      return null;
    }
  }
}
