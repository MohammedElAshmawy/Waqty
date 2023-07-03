import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Settings/presentation/controller/setting_Cubit.dart';
import 'package:wqty/Settings/presentation/controller/setting_States.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

import '../../../core/utils/app_size.dart';

class accountInfoScreen extends StatelessWidget {
  const accountInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    // print(queryData.size.height- accountInfoAppBar(context).preferredSize.height-queryData.padding.top);
    ToastContext().init(context);
    MediaQueryData queryData=MediaQuery.of(context);
    return BlocProvider(
      create: (BuildContext context) =>settingCubit(getIt(), getIt(), getIt())..getAccountInfo(),
      child: BlocConsumer<settingCubit,settingStates>(
        listener: (context,state){},
        builder: (context,state){
          return Scaffold(
            appBar: accountInfoAppBar(context),
            body: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                height: queryData.size.height-accountInfoAppBar(context).preferredSize.height-queryData.padding.top,
                child: SingleChildScrollView(
                  child: SizedBox(
                    height: 620.h,
                    // height: queryData.size.height>400?
                    // queryData.size.height- accountInfoAppBar(context).preferredSize.height-queryData.padding.top:
                    // queryData.size.height>500? KSize.getProportionateScreenHeight(850):
                    // KSize.getProportionateScreenHeight(1100),
                    child: Column(
                      children: [
                        SizedBox(height: 44.h,),
                        if (settingCubit.get(context).pickedFile == null)
                        defaultImage(context),
                        if (settingCubit.get(context).pickedFile != null)
                        uploadedImage(context),
                        SizedBox(height: 10.h,),
                        uploadImageText(context),
                        SizedBox(height: 10.h,),
                        nameRow(context),
                        SizedBox(height: 6.h,),
                        separator(context),
                        emailRow(context),
                        SizedBox(height: 6.h),
                        separator(context),
                        phoneRow(context),
                        SizedBox(height: 6.h,),
                        separator(context),
                        locationRow(context),
                        SizedBox(height: 6.h,),
                        separator(context),
                        SizedBox(height: 6.h,),
                        genderRow(context),
                        const Spacer(),
                        saveButton(context),
                        SizedBox(height: 15.h)
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  AppBar accountInfoAppBar(BuildContext context) {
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
      title: Center(
        child: Padding(
          padding: const EdgeInsets.only(right: 48.0),
          child: Text(
            KString.accountInfo,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  BlocConsumer<settingCubit,settingStates> uploadedImage(BuildContext context) {
    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
        return Center(
          child: Container(
              width:100.w,
              // KSize.screenWidth > 380
              //     ? KSize.getProportionateScreenWidth(100)
              //     : KSize.getProportionateScreenWidth(150),
              height:90.h,
              // (KSize.screenWidth > 400 && KSize.screenHeight > 550)
              //     ? KSize.getProportionateScreenWidth(50)
              //     : KSize.getProportionateScreenHeight(100),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(69.r)
              ),
              child: Image.file(settingCubit.get(context).fileToDisplay!,
                fit: BoxFit.fill,
              )
          ),
        );
      },
    );
  }


  Center defaultImage(BuildContext context) {
    return Center(
      child: Container(
          width:100.w,
          // KSize.screenWidth > 380
          //     ? KSize.getProportionateScreenWidth(100)
          //     : KSize.getProportionateScreenWidth(150),
          height:90.h,
          // (KSize.screenWidth > 400 && KSize.screenHeight > 550)
          //     ? KSize.getProportionateScreenWidth(50)
          //     : KSize.getProportionateScreenHeight(100),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(69.r),
        ),
        child: const Image(image:AssetImage(KString.defaultImageAccountInfo),
          fit: BoxFit.fill,
          )
      ),
    );
  }


  BlocConsumer uploadImageText(BuildContext context) {
    return BlocConsumer<settingCubit, settingStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return TextButton(
            onPressed: () {
              settingCubit.get(context).pickFile();
            },
            child: Text(KString.uploadImage,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize:14.sp,
                color: KColors.greenColorWithOpacity,
                fontWeight: FontWeight.w500)));
      },
    );
  }

  BlocConsumer<settingCubit,settingStates> nameRow (BuildContext context){
   return BlocConsumer<settingCubit,settingStates>(
     listener: (context,state){},
     builder: (context,state){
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
                 controller: settingCubit.get(context).nameTextEditingController,
                 style: GoogleFonts.ibmPlexSansKr().copyWith(
                     fontSize: 15.sp,
                     fontWeight: FontWeight.w400,
                     color: KColors.greyColorWithNotOpacityThink
                 ),
                 decoration: InputDecoration(
                     border: InputBorder.none,
                     hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.name : KString.name,
                     hintStyle:GoogleFonts.ibmPlexSansKr().copyWith(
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

  BlocConsumer<settingCubit,settingStates> emailRow (BuildContext context){
   return BlocConsumer<settingCubit,settingStates>(
     listener: (context,state){},
     builder: (context,state){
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
                 controller: settingCubit.get(context).emailTextEditingController,
                 style:  GoogleFonts.ibmPlexSansKr().copyWith(
                     fontSize: 15.sp,
                     fontWeight: FontWeight.w400,
                     color: KColors.greyColorWithNotOpacityThink
                 ),
                 decoration: InputDecoration(
                     border: InputBorder.none,
                     hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.email : KString.email,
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

  BlocConsumer<settingCubit,settingStates> phoneRow (BuildContext context){
    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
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
                  controller: settingCubit.get(context).phoneTextEditingController,
                  style:  GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.phone : KString.phone,
                      hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize:15.sp,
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

  BlocConsumer<settingCubit,settingStates> locationRow (BuildContext context){
    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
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
                  controller: settingCubit.get(context).locationTextEditingController,
                  style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.address : KString.location,
                      hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                          fontSize:15.sp,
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

  BlocConsumer<settingCubit,settingStates> genderRow (BuildContext context){
    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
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
            if(state is getAccountInfoErrorState||state is getAccountInfoOnCatchErrorState)
              Expanded(
                child: SizedBox(
                width: 200.w,
                    child:  Text(KString.gender,
                    style:  GoogleFonts.ibmPlexSansKr().copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: KColors.greyColorWithNotOpacityThink
                    ),
                    )
                ),
              ),
            if(state is getAccountInfoSuccessState)
            Expanded(
              child: SizedBox(
                  width: 200.w,
                  child: Text(
                      style: GoogleFonts.ibmPlexSansKr().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: KColors.greyColorWithNotOpacityThink
                  ),
                  settingCubit.get(context).userData!.gender==KString.one?
                  KString.femaleGender:KString.maleGender),
                ),
            ),
          ],
        );
      },
    );
  }

  BlocConsumer<settingCubit,settingStates> saveButton(BuildContext context){
    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
        return Container(
          width: double.infinity,
          height: 50.h,
          decoration: BoxDecoration(
              color: KColors.greenColor,
            borderRadius: BorderRadius.circular(16.r)
          ),
          child: MaterialButton(
            onPressed:
                ()async{
              settingCubit.get(context).updateProfile();
              Future.delayed(const Duration(milliseconds: 300), () async {
                await settingCubit.get(context).getAccountInfo();
              });
            },
            child: Text(KString.save,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: KColors.blackColorWithNotOpacity
              ),
            ),
          ),
        );
      },
    );
  }

  Padding separator (BuildContext context){
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 24.w),
      child: Container(
        height: 1.h,
        width: double.infinity,
        decoration: BoxDecoration(
            color: KColors.greyOfWhite,
            borderRadius: BorderRadius.circular(10.r)
        ),
      ),
    );
  }
}