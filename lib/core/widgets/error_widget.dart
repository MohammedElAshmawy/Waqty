import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class ErrorShape extends StatelessWidget {
  const ErrorShape({super.key});

  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData = MediaQuery.of(context);
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: queryData.size.height * .2,
          ),
          errorImage(context),
          SizedBox(
            height: queryData.size.height * .03,
          ),
          errorText(context),
          SizedBox(
            height: queryData.size.height * .03,
          ),
          checkConnectionText(context),
          SizedBox(
            height: queryData.size.height * .04,
          ),
          SizedBox(
            height: queryData.size.height * .2,
          ),
          button(context),
        ],
      ),
    );
  }

  Widget errorImage(BuildContext context) {
    return Image.asset(
      KString.errorImage,
      fit: BoxFit.fitWidth,
    );
  }

  Text errorText(BuildContext context) {
    return Text(
      KString.error404,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            color: KColors.babyDarkColor,
            fontSize: 26.sp,
          ),
    );
  }

  Text checkConnectionText(BuildContext context) {
    return Text(
      KString.checkYourInternet,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            color: KColors.checkConnectionColor,
            fontSize: 16.sp,
          ),
    );
  }

  Widget button(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).size.height * .03),
        child: Button(
            state: "",
            child: const Text(
              KString.backToHome,
            ),
            onPressed: () {
              Navigator.pop(context);
            }),
      ),
    );
  }
}
