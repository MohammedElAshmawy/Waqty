import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/Authentication/presentation/Widgets/button.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';

class ErrorShape extends StatelessWidget {
  const ErrorShape({super.key});

  @override
  Widget build(BuildContext context) {
   MediaQueryData queryData= MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0.w),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              errorImage(context),
              SizedBox(
                height: queryData.size.height*.03,
              ),
              errorText(context),
              SizedBox(
                height:queryData.size.height*.03,
              ),
              checkConnectionText(context),
              const Spacer(),

              SizedBox(
                height: queryData.size.height*.03,
              ),
            ],
          ),
          button(context),
        ],
      ),
    );
  }

  Widget errorImage(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Image.asset(
        KString.errorImage,
        fit: BoxFit.fitWidth,
      ),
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
        padding:  EdgeInsets.only(bottom:MediaQuery.of(context).size.height*.03),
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
