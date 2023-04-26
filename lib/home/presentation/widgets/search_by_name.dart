
import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class SearchByName extends StatelessWidget {
  final TextEditingController textController ;
  final GlobalKey<FormState> globalKey;
  final bool isSearch;
  final Function(String)? onSubmitted;
   const SearchByName({
     required this.textController,
     required this.globalKey,
     required this.isSearch,
      this.onSubmitted,
     Key? key
  }) : super(key: key);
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
        style: Theme.of(context).textTheme.headline4,
          onFieldSubmitted:(String? value){
          if(isSearch){
            onSubmitted!(value!);
          }
          },
        decoration: InputDecoration(
          prefixIcon:const Icon(Icons.search),
          suffixIcon:Image.asset("assets/images/search_filter.png"),
          hintText: KString.homeSearch,
          hintStyle: Theme.of(context).textTheme.headline4,
          contentPadding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
          filled: true,
          fillColor: KColors.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }
}