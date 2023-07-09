import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class SearchByLocation extends StatelessWidget {
  final TextEditingController textController ;
  final GlobalKey<FormState> globalKey;
  final Function(String)? onSubmitted;
   const SearchByLocation({
     required this.textController,
     required this.globalKey,
      required this.onSubmitted,
     Key? key
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Form(
      key: globalKey,
      child: TextFormField(
        textInputAction: TextInputAction.done,
        controller: textController,
        cursorColor: Colors.black45,
        textAlign: TextAlign.start,
        enableSuggestions: true,
        keyboardType: TextInputType.text,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
          fontSize: 16.sp,
        ),
          onFieldSubmitted:(String? value){
            onSubmitted!(value!);
          },
        decoration: InputDecoration(
          prefixIcon:const Icon(Icons.search),

          // suffixIcon:Image.asset("assets/images/search_filter.png"),
          hintText: KString.homeSearch,
          hintStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 16.sp,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 15.0.h),
          filled: true,
          fillColor: KColors.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}