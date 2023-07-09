import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/setting/presentation/controller/setting_states.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/setting/presentation/widgets/setting_text_app_bar.dart';
import '../../../core/utils/app_constant.dart';
import '../../../core/widgets/text_field.dart';
import '../../../setting/presentation/controller/setting_cubit.dart';
import '../../../core/utils/app_size.dart';
import '../widgets/button.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    KSize().init(context);

    MediaQueryData queryData = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const SettingTextAppBar(
        title: KString.changePassword,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: queryData.size.height * .04,
                  ),
                  changePasswordTexts(context, KString.oldPassword),
                  SizedBox(height: queryData.size.height * .02),
                  oldPasswordTextField(context),
                  SizedBox(height: queryData.size.height * .03),
                  changePasswordTexts(context, KString.newPassword),
                  SizedBox(height: queryData.size.height * .02),
                  newPasswordTextField(context),
                  SizedBox(height: queryData.size.height * .03),
                  changePasswordTexts(context, KString.confirmPassword),
                  SizedBox(height: queryData.size.height * .02),
                  confirmPasswordTextField(context),
                  SizedBox(
                    height: queryData.size.height * .5,
                  ),
                ],
              ),
            ),
            saveButton(context),
          ],
        ),
      ),
    );
  }

  Text changePasswordTexts(BuildContext context, String text) {
    return Text(text,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 14.sp,
              color: KColors.greyColorWithNotOpacityThink,
            ));
  }

  Widget oldPasswordTextField(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current) {
        return current is OnObscureTextChangedOldPasswordState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return TextFieldWidget(
          formKey: SettingCubit.get(context).oldPasswordFromKey,
          enumTextField: EnumTextField.oldPassword,
          controller:
              SettingCubit.get(context).oldPasswordTextEditingController,
          obscureText: SettingCubit.get(context).obscureText[0],
          functionVisibility: () =>
              SettingCubit.get(context).changeObscureText(oldPassword: true),
          isCircularBoarder: true,
        );
      },
    );
  }

  Widget newPasswordTextField(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current) {
        return current is OnObscureTextChangedNewPasswordState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return TextFieldWidget(
          formKey: SettingCubit.get(context).newPasswordFromKey,
          enumTextField: EnumTextField.newPassword,
          controller:
              SettingCubit.get(context).newPasswordTextEditingController,
          obscureText: SettingCubit.get(context).obscureText[1],
          functionVisibility: () =>
              SettingCubit.get(context).changeObscureText(newPassword: true),
          isCircularBoarder: true,
        );
      },
    );
  }

  Widget confirmPasswordTextField(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current) {
        return current is OnObscureTextChangedConfirmPasswordState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return TextFieldWidget(
          formKey: SettingCubit.get(context).confirmPasswordFromKey,
          enumTextField: EnumTextField.confirmPasswordSetting,
          controller:
              SettingCubit.get(context).confirmPasswordTextEditingController,
          obscureText: SettingCubit.get(context).obscureText[2],
          functionVisibility: () => SettingCubit.get(context)
              .changeObscureText(confirmPassword: true),
          passwordToConfirm:
              SettingCubit.get(context).newPasswordTextEditingController.text,
          isCircularBoarder: true,
        );
      },
    );
  }

  Widget saveButton(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current) {
        if (current is UpdatePasswordLoadingState ||
            current is UpdatePasswordErrorState ||
            current is UpdatePasswordSuccessState ||
            current is UpdatePasswordCatchErrorState ||
            current is ChangeSettingState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is UpdatePasswordErrorState) {
          KConstant.toast(state.message);
        }
        if (state is UpdatePasswordSuccessState) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 30.h),
            child: ButtonSetting(
                state: SettingCubit.get(context)
                            .oldPasswordTextEditingController
                            .text
                            .isEmpty &&
                        SettingCubit.get(context)
                            .newPasswordTextEditingController
                            .text
                            .isEmpty &&
                        SettingCubit.get(context)
                            .confirmPasswordTextEditingController
                            .text
                            .isEmpty
                    ? "OnLoadingState"
                    : "notOnLoadingState",
                child: const Text(KString.submit),
                onPressed: () async {
                  if (MyConnectivity.isOnline()) {
                    if (!SettingCubit
                                .get(context)
                            .oldPasswordFromKey
                            .currentState!
                            .validate() ||
                        !SettingCubit.get(context)
                            .newPasswordFromKey
                            .currentState!
                            .validate() ||
                        !SettingCubit.get(context)
                            .confirmPasswordFromKey
                            .currentState!
                            .validate()) {
                      return;
                    }
                    FocusScope.of(context).unfocus();
                    SettingCubit.get(context)
                        .oldPasswordFromKey
                        .currentState!
                        .save();
                    SettingCubit.get(context)
                        .newPasswordFromKey
                        .currentState!
                        .save();
                    SettingCubit.get(context)
                        .confirmPasswordFromKey
                        .currentState!
                        .save();
                    SettingCubit.get(context).updatePassword();
                  } else {
                    KConstant.toast(KString.errorToast);
                  }
                }),
          ),
        );
      },
    );
  }
}
