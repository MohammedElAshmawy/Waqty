import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wqty/core/utils/app_size.dart';
import '../../../core/theme/app_colors/app_colors_white_theme.dart';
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
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: KColors.blackColor,
              fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                  ? 15
                  : KSize.screenWidth > 400
                      ? KSize.getProportionateScreenHeight(15)
                      : KSize.screenHeight > 400
                          ? KSize.getProportionateScreenWidth(15)
                          : ((KSize.screenWidth + KSize.screenHeight) / 2) *
                              .02,
            ),
        obscureText: enumTextField == EnumTextField.password ||
                enumTextField == EnumTextField.confirmPassword
            ? obscureText
            : false,
        cursorColor: KColors.greyColorWithNotOpacityThink,
        decoration: textFormFieldInputDecoration(context),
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
        return "Enter right Phone";
      }
      return null;
    } else if (enumTextField == EnumTextField.password) {
      if (value!.isEmpty || value.length < 8) {
        return "Password is too short";
      }
      return null;
    } else if (enumTextField == EnumTextField.confirmPassword) {
      if (value!.isEmpty || value != passwordToConfirm || value.length < 8) {
        return "Password not identical";
      }
      return null;
    } else if (enumTextField == EnumTextField.firstName) {
      if (value!.isEmpty) {
        return "Enter First Name";
      }
      return null;
    } else if (enumTextField == EnumTextField.lastName) {
      if (value!.isEmpty) {
        return "Enter Last Name";
      }
      return null;
    } else if (enumTextField == EnumTextField.email) {
      if (value!.isEmpty || !value!.toString().contains("@")) {
        return "Enter Valid Email";
      }
      return null;
    } else if (enumTextField == EnumTextField.stateCode) {
      if (value!.isEmpty || value!.length != 1) {
        return "Code is Wrong";
      }
      return null;
    } else if (enumTextField == EnumTextField.verifyCode) {
      if (value!.isEmpty) {
        return "";
      }
      return null;
    } else if (enumTextField == EnumTextField.writeReview) {
      if (value!.isEmpty) {
        return "you should write review";
      }
      return null;
    } else if (enumTextField == EnumTextField.name) {
      if (value!.isEmpty) {
        return "Enter Name";
      }
      return null;
    } else if (enumTextField == EnumTextField.age) {
      if (value!.isEmpty) {
        return "Enter The age";
      }
      return null;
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
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 15
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(15)
                    : KSize.screenHeight > 400
                        ? KSize.getProportionateScreenWidth(15)
                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
            color: KColors.greyColorWithNotOpacityThink,
          ),
      hintStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 15
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(15)
                    : KSize.screenHeight > 400
                        ? KSize.getProportionateScreenWidth(15)
                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
            color: KColors.greyColorWithNotOpacityThink,
          ),
      contentPadding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: enumTextField == EnumTextField.writeReview ? 20 : 5),
      filled: true,
      fillColor: isCircularBoarder?KColors.whiteColor:KColors.backgroundColor,
      enabledBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.greyOfWhite, 14)
          : textFormFieldBorder(KColors.blackColor),
      focusedBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.greyOfWhite, 14)
          : textFormFieldBorder(KColors.blackColor),
      focusedErrorBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.errorColor, 14)
          : textFormFieldBorder(KColors.errorColor),
      errorBorder: isCircularBoarder
          ? textFormFieldCircularBorder(KColors.errorColor, 14)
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
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 15
                : KSize.screenWidth > 400
                ? KSize.getProportionateScreenHeight(15)
                : KSize.screenHeight > 400
                ? KSize.getProportionateScreenWidth(15)
                : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
            color: KColors.blackThinkColor,
          ),
        ),
        Icon(
          Icons.arrow_drop_down,
          size: KSize.screenWidth > 400?15:12,
          color: KColors.blackThinkColor,
        ),
      ],
    );
  }

  IconButton? suffixIcon() {
    return enumTextField == EnumTextField.password ||
            enumTextField == EnumTextField.confirmPassword
        ? IconButton(
            splashColor: KColors.whiteColor,
            onPressed: () => functionVisibility!(),
            icon: Icon(
              obscureText ? Icons.visibility : Icons.visibility_off,
              color: KColors.blackColor,
              size: KSize.getProportionateScreenHeight(30),
            ),
          )
        : null;
  }

  TextInputType keyboardType(EnumTextField enumTextField) {
    if (enumTextField == EnumTextField.phone) {
      return TextInputType.phone;
    } else if (enumTextField == EnumTextField.password) {
      return TextInputType.visiblePassword;
    } else if (enumTextField == EnumTextField.confirmPassword) {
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
    } else {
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
        return KString.registerFormFieldPhone;
      }else{
        return KString.confirmAppointmentPhoneNumber;
      }
    } else if (enumTextField == EnumTextField.password) {
      return KString.registerFormFieldPassword;
    } else if (enumTextField == EnumTextField.confirmPassword) {
      return KString.confirmPassword;
    } else if (enumTextField == EnumTextField.firstName) {
      return KString.registerFormFieldFirstName;
    } else if (enumTextField == EnumTextField.lastName) {
      return KString.registerFormFieldLastName;
    } else if (enumTextField == EnumTextField.email) {
      return KString.registerFormFieldEmail;
    } else if (enumTextField == EnumTextField.stateCode) {
      return KString.registerFormFieldCode;
    } else if (enumTextField == EnumTextField.verifyCode) {
      return "_";
    } else if (enumTextField == EnumTextField.writeReview) {
      return KString.writeReviewsHintControllerText;
    } else if (enumTextField == EnumTextField.name) {
      return KString.confirmAppointmentName;
    } else if (enumTextField == EnumTextField.age) {
      return KString.confirmAppointmentAge;
    } else {
      return "";
    }
  }
}
