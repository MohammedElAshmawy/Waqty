import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class SearchByNameOrCategory extends StatelessWidget {
  final TextEditingController? textController;
  final GlobalKey<FormState>? globalKey;
  final bool isSearch;
  final bool nameForName;
  final Function(String)? onSubmitted;

  const SearchByNameOrCategory({
    required this.isSearch,
    required this.nameForName,
      this.textController,
      this.globalKey,
      this.onSubmitted,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: globalKey,
      child: TextFormField(
        enabled: isSearch,
        autofocus: isSearch,
        textInputAction: TextInputAction.done,
        controller: textController,
        cursorColor: Colors.black45,
        textAlign: TextAlign.start,
        enableSuggestions: true,
        keyboardType: TextInputType.text,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 16.sp,
              color: KColors.greyColorWithNotOpacityThink,
            ),
        onFieldSubmitted: (String? value) {
          if (isSearch) {
            ///
            if(nameForName){

            }else{

            }
            onSubmitted!(value!);
          }
        },
        decoration: searchInputDecoration(context),
      ),
    );
  }

  InputDecoration searchInputDecoration(BuildContext context) {
    return InputDecoration(
      prefixIcon: const Icon(Icons.search),
      ///
      suffixIcon: Image.asset("assets/images/search_filter.png"),
      hintText: KString.homeSearch,
      hintStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.greyColorWithNotOpacityThink,
          ),
      contentPadding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      filled: true,
      fillColor: KColors.whiteColor,
      enabledBorder: textFormFieldBorder(KColors.greyOfWhite, 12.r),
      disabledBorder: textFormFieldBorder(KColors.greyOfWhite, 12.r),
      focusedBorder: textFormFieldBorder(KColors.greyOfWhite, 12.r),
    );
  }

  OutlineInputBorder textFormFieldBorder(Color color, double radius) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: color,
      ),
      borderRadius: BorderRadius.circular(radius),
    );
  }
}
