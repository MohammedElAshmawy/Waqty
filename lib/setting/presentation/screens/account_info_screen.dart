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
    MediaQueryData queryData = MediaQuery.of(context);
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

  BlocConsumer<SettingCubit, SettingStates> uploadedImage(
      BuildContext context) {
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
            SizedBox(
              width: 60.w,
              child: Text(
                KString.name,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
              ),
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: TextFormField(
                  controller: SettingCubit
                      .get(context)
                      .nameTextEditingController,
                  style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is GetAccountInfoSuccessState
                          ? SettingCubit
                          .get(context)
                          .userData!
                          .name
                          : KString.name,
                      hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: KColors.greyColorWithNotOpacityThink
                      )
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
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
              ),
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: TextFormField(
                  controller: SettingCubit
                      .get(context)
                      .emailTextEditingController,
                  style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is GetAccountInfoSuccessState
                          ? SettingCubit
                          .get(context)
                          .userData!
                          .email
                          : KString.email,
                      hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: KColors.greyColorWithNotOpacityThink
                      )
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
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
              ),
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: TextFormField(
                  controller: SettingCubit
                      .get(context)
                      .phoneTextEditingController,
                  style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is GetAccountInfoSuccessState
                          ? SettingCubit
                          .get(context)
                          .userData!
                          .phone
                          : KString.phone,
                      hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: KColors.greyColorWithNotOpacityThink
                      )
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
            SizedBox(
              width: 60.w,
              child: Text(
                KString.location,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
              ),
            ),
            SizedBox(width: 30.w),
            Expanded(
              child: SizedBox(
                width: 200.w,
                child: TextFormField(
                  controller: SettingCubit
                      .get(context)
                      .locationTextEditingController,
                  style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is GetAccountInfoSuccessState
                          ? SettingCubit
                          .get(context)
                          .userData!
                          .address
                          : KString.location,
                      hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: KColors.greyColorWithNotOpacityThink
                      )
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
            SizedBox(
              width: 60.w,
              child: Text(
                KString.gender,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
              ),
            ),
            SizedBox(width: 30.w),
            if(state is GetAccountInfoErrorState ||
                state is GetAccountInfoOnCatchErrorState)
              Expanded(
                child: SizedBox(
                    width: 200.w,
                    child: Text(KString.gender,
                      style: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: KColors.greyColorWithNotOpacityThink
                      ),
                    )
                ),
              ),
            if(state is GetAccountInfoSuccessState)
              Expanded(
                child: SizedBox(
                  width: 200.w,
                  child: Text(
                      style: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: KColors.greyColorWithNotOpacityThink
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
                state: "",
                // state: state is OnAddReviewLoadingState
                //     ? "OnLoadingState"
                //     : "notOnLoadingState",
                child: const Text(KString.save),
                onPressed: () async {
                  //   if (!HomeCubit.get(context)
                  //       .writeReviewGlobalKey
                  //       .currentState!
                  //       .validate()) {
                  //     return;
                  //   }
                  //   FocusScope.of(context).unfocus();
                  //   HomeCubit.get(context)
                  //       .writeReviewGlobalKey
                  //       .currentState!
                  //       .save;
                  //   HomeCubit.get(context)
                  //       .addReview(HomeCubit.get(context).providerDetails.id);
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