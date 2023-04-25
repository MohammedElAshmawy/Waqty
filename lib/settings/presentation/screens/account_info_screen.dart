import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toast/toast.dart';
import 'package:wqty/Settings/presentation/controller/setting_Cubit.dart';
import 'package:wqty/Settings/presentation/controller/setting_States.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

class accountInfoScreen extends StatelessWidget {
  const accountInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);

    return BlocConsumer<settingCubit,settingStates>(
      listener: (context,state){},
      builder: (context,state){
        return Scaffold(
          appBar: accountInfoAppBar(context),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                KConstant.expandedSizedBox(1),
                if (settingCubit.get(context).pickedFile == null)
                defaultImage(context),
                KConstant.expandedSizedBox(1),
                if (settingCubit.get(context).pickedFile != null)
                uploadedImage(context),
                KConstant.expandedSizedBox(1),
                uploadImageText(context),
                KConstant.expandedSizedBox(1),
                nameRow(context),
                SizedBox(height: 6,),
                separator(context),
                KConstant.expandedSizedBox(1),
                emailRow(context),
                SizedBox(height: 6,),
                separator(context),
                KConstant.expandedSizedBox(1),
                phoneRow(context),
                SizedBox(height: 6,),
                separator(context),
                KConstant.expandedSizedBox(1),
                locationRow(context),
                SizedBox(height: 6,),
                separator(context),
                KConstant.expandedSizedBox(1),
                genderRow(context),
                SizedBox(height: 6,),
                separator(context),
                KConstant.expandedSizedBox(40),
                saveButton(context),
                KConstant.expandedSizedBox(5),
              ],
            ),
          ),
        );
      },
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

  Center uploadedImage(BuildContext context) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(69)
        ),
        child: Image.file(settingCubit.get(context).fileToDisplay!,
        fit: BoxFit.fill,
        )
      ),
    );
  }


  Center defaultImage(BuildContext context) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(69),
        ),
        child: Image(image:AssetImage(KString.defaultImageAccountInfo),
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
                fontSize: 14,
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
           Text(
             KString.name,
             style: GoogleFonts.ibmPlexSansKr().copyWith(
                 fontSize: 16,
                 fontWeight: FontWeight.w400,
                 color: KColors.greyColorWithNotOpacityThink
             ),
           ),
           SizedBox(width: 70,),
           Container(
             width: 200,
             child: TextFormField(
               controller: settingCubit.get(context).nameTextEditingController,
               style:  GoogleFonts.ibmPlexSansKr().copyWith(
                   fontSize: 16,
                   fontWeight: FontWeight.w400,
                   color: KColors.greyColorWithNotOpacityThink
               ),
               decoration: InputDecoration(
                   border: InputBorder.none,
                   hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.name : KString.name,
                   hintStyle:GoogleFonts.ibmPlexSansKr().copyWith(
                       fontSize: 16,
                       fontWeight: FontWeight.w400,
                       color: KColors.greyColorWithNotOpacityThink
                   )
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
           Text(
             KString.email,
             style: GoogleFonts.ibmPlexSansKr().copyWith(
                 fontSize: 16,
                 fontWeight: FontWeight.w400,
                 color: KColors.greyColorWithNotOpacityThink
             ),
           ),
           SizedBox(width: 70,),
           Container(
             width: 200,
             child: TextFormField(
               controller: settingCubit.get(context).emailTextEditingController,
               style:  GoogleFonts.ibmPlexSansKr().copyWith(
                   fontSize: 16,
                   fontWeight: FontWeight.w400,
                   color: KColors.greyColorWithNotOpacityThink
               ),
               decoration: InputDecoration(
                   border: InputBorder.none,
                   hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.email : KString.email,
                   hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                       fontSize: 16,
                       fontWeight: FontWeight.w400,
                       color: KColors.greyColorWithNotOpacityThink
                   )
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
            Text(
              KString.phone,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: KColors.greyColorWithNotOpacityThink
              ),
            ),
            SizedBox(width: 70,),
            Container(
              width: 200,
              child: TextFormField(
                controller: settingCubit.get(context).phoneTextEditingController,
                style:  GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
                decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.phone : KString.phone,
                    hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: KColors.greyColorWithNotOpacityThink
                    )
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
            Text(
              KString.location,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: KColors.greyColorWithNotOpacityThink
              ),
            ),
            SizedBox(width: 60,),
            Container(
              width: 200,
              child: TextFormField(
                controller: settingCubit.get(context).locationTextEditingController,
                style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
                decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: state is getAccountInfoSuccessState ?settingCubit.get(context).userData!.address : KString.location,
                    hintStyle: GoogleFonts.ibmPlexSansKr().copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: KColors.greyColorWithNotOpacityThink
                    )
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
            Text(
              KString.gender,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: KColors.greyColorWithNotOpacityThink
              ),
            ),
            SizedBox(width: 70,),
            if(state is getAccountInfoSuccessState)
            Container(
                width: 200,
                child: Text(
                    style: GoogleFonts.ibmPlexSansKr().copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: KColors.greyColorWithNotOpacityThink
                ),
                settingCubit.get(context).userData!.gender==KString.one?
                KString.femaleGender:KString.maleGender),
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
          width: 310,
          height: 50,
          decoration: BoxDecoration(
              color: KColors.greenColor,
            borderRadius: BorderRadius.circular(16)
          ),
          child: MaterialButton(
            onPressed:
                ()async{
              settingCubit.get(context).updateProfile();
              Future.delayed(Duration(milliseconds: 300), () {
                settingCubit.get(context).getAccountInfo();
              });

            },
            child: Text(KString.save,
              style: GoogleFonts.ibmPlexSansKr().copyWith(
                  fontSize: 14,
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
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        height: 1,
        width: double.infinity,
        decoration: BoxDecoration(
            color: KColors.greyOfWhite,
            borderRadius: BorderRadius.circular(10)
        ),
      ),
    );
  }

}