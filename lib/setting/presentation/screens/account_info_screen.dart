import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/setting/presentation/controller/setting_states.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/setting/presentation/widgets/button.dart';
import 'package:wqty/setting/presentation/widgets/text_field.dart';


class AccountInfoScreen extends StatelessWidget {
  const AccountInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: accountInfoAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              child: BlocConsumer<SettingCubit, SettingStates>(
                buildWhen: (previous, current){
                  if (current is GetAccountInfoLoadingState ||
                      current is GetAccountInfoErrorState ||
                      current is GetAccountInfoSuccessState ||
                      current is GetAccountInfoOnCatchErrorState
                  ) {
                    return true;
                  }else{
                    return false;
                  }
                },
                listener: (context, state) {},
                builder: (context, state) {
                  return state is GetAccountInfoLoadingState
                      ? Center(
                          child: CircularProgressIndicator(
                            color: KColors.blackColorWithNotOpacity,
                          ),
                        )
                      : Column(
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
                            separator(context),
                            showUserDate(context, EnumTextField.email),
                            separator(context),
                            showUserDate(context, EnumTextField.phone),
                            separator(context),
                            SizedBox(
                              height: 15.h,
                            ),
                            showUserLocation(context),
                            SizedBox(
                              height: 15.h,
                            ),
                            separator(context),
                            SizedBox(
                              height: 15.h,
                            ),
                            showUserGender(context),
                            SizedBox(height: 15.h),
                            separator(context),
                            SizedBox(
                              height: 150.h,
                            ),
                          ],
                        );
                },
              ),
            ),
            saveButton(context),
          ],
        ),
      ),
    );
  }

  AppBar accountInfoAppBar(BuildContext context) {
    return AppBar(
      elevation: 0.0,
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(
          Icons.arrow_back_ios_outlined,
          size: 18.r,
          color: KColors.blackColor,
        ),
      ),
      title: Text(
        KString.accountInfo,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 16.sp,
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
      centerTitle: true,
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
            color: KColors.whiteColor,
            shape: BoxShape.circle,
            image: SettingCubit.get(context).pickedFile == null
                ? DecorationImage(
                    image: NetworkImage(SettingCubit.get(context)
                        .userData!
                        .message
                        .user
                        .photo!),
                    fit: BoxFit.fitHeight,
                  )
                : DecorationImage(
                    image: FileImage(SettingCubit.get(context).fileToDisplay!),
                    fit: BoxFit.fitHeight,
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
        child: Text(KString.uploadImage,
            style: GoogleFonts.ibmPlexSansKr().copyWith(
                fontSize: 14.sp,
                color: KColors.greenColorWithNoOpacity,
                fontWeight: FontWeight.w500)));
  }

  Row showUserDate(BuildContext context,EnumTextField enumTextField){
    return Row(
      children: [
        Text(
            enumTextField.name,
            style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.greyColorWithNotOpacityThink
            )
        ),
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
                    : SettingCubit.get(context).userData!.message.user.phone,
          ),
        ),
      ],
    );
  }

  Row showUserLocation(BuildContext context){
    return Row(
      children: [
        Text(
            KString.location,
            style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.greyColorWithNotOpacityThink
            )
        ),
        Expanded(
          child: Text(
              SettingCubit.get(context).userData!.message.user.address.toString(),
              textAlign: TextAlign.right,
              style:Theme.of(context)
                  .textTheme
                  .displayMedium!
                  .copyWith(fontSize: 16.sp, color: KColors.blackColorWithNotOpacity),
          ),
        ),
      ],
    );
  }

  Row showUserGender(BuildContext context){
    return Row(
      children: [
        Text(
            KString.gender,
            style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.greyColorWithNotOpacityThink
            )
        ),
        Expanded(
          child: Text(
            SettingCubit.get(context).userData!.message.user.gender == 0
                ? KString.femaleGender
                : KString.maleGender,
            textAlign: TextAlign.right,
            style:Theme.of(context)
                .textTheme
                .displayMedium!
                .copyWith(fontSize: 16.sp, color: KColors.blackColorWithNotOpacity),
          ),
        ),
      ],
    );
  }

///
  ///
  ///
  ///

  BlocConsumer<SettingCubit, SettingStates> saveButton(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 30.h),
            child: ButtonSetting(
                state:state is UpdateProfileLoadingState
                    ? "OnLoadingState"
                    : "notOnLoadingState",
                child: const Text(KString.save),
                onPressed: () async {
                  if(SettingCubit.get(context).emailFromKey.currentState!.validate()){
                    SettingCubit.get(context).updateProfile();
                    Navigator.of(context).pop();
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