import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/widgets/error_widget.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/features/setting/presentation/controller/setting_states.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/setting/presentation/widgets/button.dart';
import 'package:wqty/features/setting/presentation/widgets/setting_text_app_bar.dart';
import 'package:wqty/features/setting/presentation/widgets/text_field.dart';


class AccountInfoScreen extends StatelessWidget {
  const AccountInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const SettingTextAppBar(title: AppStrings.accountInfo,),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          child: BlocConsumer<SettingCubit, SettingStates>(
            buildWhen: (previous, current) {
              if (current is GetAccountInfoLoadingState ||
                  current is GetAccountInfoErrorState ||
                  current is GetAccountInfoSuccessState ||
                  current is GetAccountInfoOnCatchErrorState) {
                return true;
              } else {
                return false;
              }
            },
            listener: (context, state) {},
            builder: (context, state) {
              return state is GetAccountInfoLoadingState
                  ? Center(
                      child: CircularProgressIndicator(
                        color: KColors.blackColorMediumSize,
                      ),
                    )
                  : SettingCubit.get(context).userData != null
                      ? Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Column(
                              children: [
                                SizedBox(height: 40.h),
                                providerImage(context),
                                SizedBox(
                                  height: 10.h,
                                ),
                                uploadImageText(context),
                                SizedBox(
                                  height: 40.h,
                                ),
                                showUserDate(context, EnumTextField.name),
                                showUserDate(context, EnumTextField.email),
                                showUserDate(context, EnumTextField.phone),
                                SizedBox(
                                  height: 12.h,
                                ),
                                showUserLocation(context),
                                SizedBox(
                                  height: 12.h,
                                ),
                                separator(context),
                                SizedBox(
                                  height: 12.h,
                                ),
                                showUserGender(context),
                                SizedBox(height: 12.h),
                                separator(context),
                                SizedBox(
                                  height: 130.h,
                                ),
                              ],
                            ),
                            saveButton(context),
                          ],
                        )
                      :  const ErrorShape();
            },
          ),
        ),
      ),
    );
  }



  Widget providerImage(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current){
        return current is PickFileLoadingState || current is PickFileSuccessState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          height: 100.r,
          width: 100.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: KColors.greyOfWhite,
            shape: BoxShape.circle,
            image: SettingCubit.get(context).fileToDisplay == null
                ? SettingCubit.get(context).userData!.message.user.photo==null?
            null
                :DecorationImage(
                    image: NetworkImage(SettingCubit.get(context)
                        .userData!
                        .message
                        .user
                        .photo!),
                    fit: BoxFit.fitWidth,
                  )
                : DecorationImage(
                    image: FileImage(SettingCubit.get(context).fileToDisplay!),
                    fit: BoxFit.fitWidth,
                  ),
          ),
        );
      },
    );
  }

  TextButton uploadImageText(BuildContext context) {
    return TextButton(
        onPressed: () {
          SettingCubit.get(context).pickFile();

        },
        child: Text(AppStrings.uploadImage,
            style: GoogleFonts.ibmPlexSansKr().copyWith(
                fontSize: 14.sp,
                color: KColors.greenColorWithNoOpacity,
                fontWeight: FontWeight.w500)));
  }

  BlocConsumer showUserDate(BuildContext context, EnumTextField enumTextField) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current){
        if (current is ChangeSettingState ) {
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return Row(
          children: [
            Text(enumTextField.name,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: KColors.greyColorWithNotOpacityThink)),
            Expanded(
              child: AccountInformationTextField(
                formKey: enumTextField == EnumTextField.name
                    ? SettingCubit.get(context).nameFromKey
                    : enumTextField == EnumTextField.email
                        ? SettingCubit.get(context).emailFromKey
                        : SettingCubit.get(context).phoneFromKey,
                enumTextField: enumTextField,
                controller: enumTextField == EnumTextField.name
                    ? SettingCubit.get(context).nameTextEditingController
                    : enumTextField == EnumTextField.email
                        ? SettingCubit.get(context).emailTextEditingController
                        : SettingCubit.get(context).phoneTextEditingController,
                hintText: enumTextField == EnumTextField.name
                    ? SettingCubit.get(context).userData!.message.user.name
                    : enumTextField == EnumTextField.email
                        ? SettingCubit.get(context).userData!.message.user.email
                        : SettingCubit.get(context)
                            .userData!
                            .message
                            .user
                            .phone,
              ),
            ),
          ],
        );
      },
    );
  }

  Row showUserLocation(BuildContext context){
    return Row(
      children: [
        Text(
            AppStrings.location,
            style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.greyColorWithNotOpacityThink
            )
        ),
        Expanded(
          child: Text(
              SettingCubit.get(context).userData!.message.user.address??"....,....",
              textAlign: TextAlign.right,
              style:Theme.of(context)
                  .textTheme
                  .displayMedium!
                  .copyWith(fontSize: 16.sp, color: KColors.blackColorMediumSize),
          ),
        ),
      ],
    );
  }

  Row showUserGender(BuildContext context){
    return Row(
      children: [
        Text(
            AppStrings.gender,
            style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.greyColorWithNotOpacityThink
            )
        ),
        Expanded(
          child: Text(
            SettingCubit.get(context).userData!.message.user.gender == 0
                ? AppStrings.femaleGender
                : AppStrings.maleGender,
            textAlign: TextAlign.right,
            style:Theme.of(context)
                .textTheme
                .displayMedium!
                .copyWith(fontSize: 16.sp, color: KColors.blackColorMediumSize),
          ),
        ),
      ],
    );
  }


  BlocConsumer<SettingCubit, SettingStates> saveButton(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      buildWhen: (previous, current) {
        if (current is PickFileSuccessState || current is ChangeSettingState ||
            current is UpdateProfileLoadingState ||current is  UpdateProfileSuccessState ||
            current is UpdateProfileErrorState ||current is  UpdateProfileCatchErrorState
        ) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        // print(1);
        // if (SettingCubit.get(context).fileToDisplay != null) {
        //   print(SettingCubit.get(context).userData!.message.user.photo);
        //   KConstant.setDataInShared(
        //       key: "image",
        //       value: SettingCubit.get(context).fileToDisplay!.path);
        // }
      },
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 30.h),
            child: ButtonSetting(
                state: (SettingCubit.get(context).fileToDisplay == null &&
                        SettingCubit.get(context).nameTextEditingController.text.isEmpty &&
                        SettingCubit.get(context).emailTextEditingController.text.isEmpty &&
                        SettingCubit.get(context).phoneTextEditingController.text.isEmpty)||
                    (state is UpdateProfileLoadingState)
                    ? "OnLoadingState"
                    : "notOnLoadingState",
                child: const Text(AppStrings.save),
                onPressed: () async {
                  if (MyConnectivity.isOnline()) {
                    if (!SettingCubit.get(context).nameFromKey.currentState!.validate() ||
                        !SettingCubit.get(context).emailFromKey.currentState!.validate() ||
                        !SettingCubit.get(context).phoneFromKey.currentState!.validate() ||
                        (SettingCubit.get(context).fileToDisplay == null &&
                            SettingCubit.get(context).nameTextEditingController.text.isEmpty &&
                            SettingCubit.get(context).emailTextEditingController.text.isEmpty &&
                            SettingCubit.get(context).phoneTextEditingController.text.isEmpty)) {
                      return;
                    }
                    print(12);
                    await  SettingCubit.get(context).updateProfile();

                    Navigator.of(context).pop();
                    print(34);
                    SettingCubit.get(context).getAccountInfo();
                  }else{
                    KConstant.toast(AppStrings.errorToast);
                  }
                }),
          ),
        );
      },
    );
  }

  Widget separator(BuildContext context) {
    return Divider(
      color: KColors.greyOfWhite,
    );
  }
}