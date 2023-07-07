import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/setting/presentation/controller/setting_states.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/setting/presentation/widgets/button.dart';


class AccountInfoScreen extends StatelessWidget {
  const AccountInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      appBar: accountInfoAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              child: BlocConsumer<SettingCubit, SettingStates>(
                listener: (context, state) {},
                builder: (context, state) {
                  return state is GetAccountInfoLoadingState?
                  Center(child: CircularProgressIndicator(
                    color: KColors.blackColor,
                  ),)
                  :
                    Column(
                    children: [
                      SizedBox(
                        height: 40.h,
                      ),
                      if (SettingCubit.get(context).pickedFile == null)
                        defaultImage(context),
                      if (SettingCubit.get(context).pickedFile != null)
                        uploadedImage(context),
                      SizedBox(
                        height: 10.h,
                      ),
                      uploadImageText(context),
                      SizedBox(
                        height: 10.h,
                      ),
                      nameRow(context),
                      SizedBox(
                        height: 6.h,
                      ),
                      separator(context),
                      emailRow(context),
                      SizedBox(height: 6.h),
                      separator(context),
                      phoneRow(context),
                      SizedBox(
                        height: 6.h,
                      ),
                      separator(context),
                      locationRow(context),
                      SizedBox(
                        height: 6.h,
                      ),
                      separator(context),
                      SizedBox(
                        height: 6.h,
                      ),
                      genderRow(context),
                      SizedBox(height: 15.h)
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

  BlocConsumer<SettingCubit, SettingStates> uploadedImage(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Center(
          child: Container(
              width: 100.w,
              height: 90.h,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(69.r)
              ),
              child: Image.file(SettingCubit
                  .get(context)
                  .fileToDisplay!,
                fit: BoxFit.fill,
              )
          ),
        );
      },
    );
  }

  Widget defaultImage(BuildContext context) {
    return
      Container(
        width: 100.r,
        height: 100.r,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(69.r),
        ),
        child: const Image(image: AssetImage(KString.defaultImageAccountInfo),
          fit: BoxFit.fill,
        )
    );

  //   Container(
    //       height: 100.r,
    //       width: 100.r,
    //       alignment: Alignment.center,
    //       decoration: BoxDecoration(
    //         color: Colors.grey[300],
    //         shape: BoxShape.circle,
    //         image: SettingCubit.get(context).pickedFile == null
    //             ? null
    //             : DecorationImage(
    //           image: FileImage(SettingCubit.get(context).fileToDisplay!,
    //         ),
    //       ),
    //     ));
  }

  BlocConsumer uploadImageText(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return TextButton(
            onPressed: () {
              SettingCubit.get(context).pickFile();
            },
            child: Text(KString.uploadImage,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 14.sp,
                    color: KColors.greenColorWithOpacity,
                    fontWeight: FontWeight.w500)));
      },
    );
  }

  BlocConsumer<SettingCubit, SettingStates> nameRow(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Row(
          children: [
            Text(
              KString.name,
              style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.greyColorWithNotOpacityThink
              )
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: TextFormField(
                  textAlign: TextAlign.right,
                  controller: SettingCubit
                      .get(context)
                      .nameTextEditingController,
                  style:Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontSize: 16.sp,
                      color: KColors.blackColorWithNotOpacity
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is GetAccountInfoSuccessState
                          ? SettingCubit
                          .get(context)
                          .userData!
                          .name
                          : KString.name,
                      hintStyle:Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: 16.sp,
                        color: KColors.blackColorWithNotOpacity
                      ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  BlocConsumer<SettingCubit, SettingStates> emailRow(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Row(
          children: [
            SizedBox(
              width: 60.w,
              child: Text(
                KString.email,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: KColors.greyColorWithNotOpacityThink
                )
              ),
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: Form(
                  key: SettingCubit.get(context).emailFromKey,
                  child: TextFormField(
                    textAlign: TextAlign.right,
                    controller: SettingCubit
                        .get(context)
                        .emailTextEditingController,
                    style:Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: 16.sp,
                        color: KColors.blackColorWithNotOpacity
                    ),
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: state is GetAccountInfoSuccessState
                            ? SettingCubit
                            .get(context)
                            .userData!
                            .email
                            : KString.email,
                        hintStyle:Theme.of(context).textTheme.displayMedium!.copyWith(
                            fontSize: 16.sp,
                            color: KColors.blackColorWithNotOpacity
                        ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  BlocConsumer<SettingCubit, SettingStates> phoneRow(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Row(
          children: [
            SizedBox(
              width: 60.w,
              child: Text(
                KString.phone,
                style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: KColors.greyColorWithNotOpacityThink
                )
              ),
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: Form(
                  key: SettingCubit.get(context).phoneFromKey,
                  child: TextFormField(
                    textAlign: TextAlign.right,
                    controller: SettingCubit
                        .get(context)
                        .phoneTextEditingController,
                    style:Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: 16.sp,
                        color: KColors.blackColorWithNotOpacity
                    ),
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: state is GetAccountInfoSuccessState
                            ? SettingCubit
                            .get(context)
                            .userData!
                            .phone
                            : KString.phone,
                        hintStyle:Theme.of(context).textTheme.displayMedium!.copyWith(
                            fontSize: 16.sp,
                            color: KColors.blackColorWithNotOpacity
                        ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  BlocConsumer<SettingCubit, SettingStates> locationRow(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Row(
          children: [
            Text(
              KString.location,
              style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 16.sp,
                  color: KColors.greyColorWithNotOpacityThink
              ),
            ),
            SizedBox(width: 30.w),
            const Spacer(),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: TextFormField(
                  textAlign: TextAlign.right,
                  controller: SettingCubit
                      .get(context)
                      .locationTextEditingController,
                  style:Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontSize: 16.sp,
                      color: KColors.blackColorWithNotOpacity
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is GetAccountInfoSuccessState
                          ? SettingCubit
                          .get(context)
                          .userData!
                          .address
                          : KString.location,
                      hintStyle:Theme.of(context).textTheme.displayMedium!.copyWith(
                          fontSize: 16.sp,
                          color: KColors.blackColorWithNotOpacity
                      ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  BlocConsumer<SettingCubit, SettingStates> genderRow(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Row(
          children: [
            Text(
              KString.gender,
              style:Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 16.sp,
                  color: KColors.greyColorWithNotOpacityThink
              )
            ),
            SizedBox(width: 30.w),
            if(state is GetAccountInfoErrorState ||
                state is GetAccountInfoOnCatchErrorState)
              Expanded(
                child: SizedBox(
                    width: 200.w,
                    child: Text(KString.gender,
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(
                          fontSize: 16.sp,
                          color: KColors.blackColorWithNotOpacity
                      ),
                    )
                ),
              ),
            if(state is GetAccountInfoSuccessState)
              Expanded(
                child: SizedBox(
                  width: 200.w,
                  child: Text(
                      textAlign: TextAlign.right,
                      style:Theme.of(context).textTheme.displayMedium!.copyWith(
                          fontSize: 16.sp,
                          color: KColors.blackColorWithNotOpacity
                      ),
                      SettingCubit
                          .get(context)
                          .userData!
                          .gender == KString.one ?
                      KString.femaleGender : KString.maleGender),
                ),
              ),
          ],
        );
      },
    );
  }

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