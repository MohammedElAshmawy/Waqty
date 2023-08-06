import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';

class SearchByLocation extends StatelessWidget {
  final NetworkInfo networkInfo;
  final TextEditingController textController ;
  final GlobalKey<FormState> globalKey;
  final Function(String)? onSubmitted;
    SearchByLocation({
     required this.textController,
     required this.globalKey,
      required this.onSubmitted,
     super.key}): networkInfo = getIt();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: globalKey,
      child: TextFormField(
        textInputAction: TextInputAction.done,
        controller: textController,
        cursorColor: KColors.blackColorMediumSize,
        textAlign: TextAlign.start,
        enableSuggestions: true,
        keyboardType: TextInputType.text,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
          fontSize: 16.sp,
          color: KColors.resentInColor,
        ),
        onFieldSubmitted: (String? value) async {
          if (await networkInfo.isOnline) {
            onSubmitted!(value!);
          } else {
            if (context.mounted) {
              KConstant.errorAlertDialog(context, ImageAsset.networkErrorImage,
                  AppStrings.netWorkErrorText, null);
            } else {
              return;
            }
          }
        },
        decoration: InputDecoration(
          prefixIcon:const Icon(Icons.search),

          // suffixIcon:Image.asset("assets/images/search_filter.png"),
          hintText: AppStrings.homeSearch,
            hintStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 16.sp,
              color: KColors.resentInColor,
            ),
          contentPadding: EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 15.0.h),
          filled: true,
          fillColor: KColors.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }
}