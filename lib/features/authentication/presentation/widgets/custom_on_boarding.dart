import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/media_query_values.dart';

class CustomOnBoarding extends StatelessWidget {
  final String title;
  final String image;
  final String description;

  const CustomOnBoarding({
    required this.title,
    required this.image,
    required this.description,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              color: KColors.blackColorMediumSize,
                  fontSize: (MediaQueryValues(context).height > 600 && MediaQueryValues(context).width > 500)
                      ? 35.sp
                      : ((MediaQueryValues(context).width + MediaQueryValues(context).height) / 2) * .05.sp,
                ),
          ),
          SizedBox(
            height: MediaQueryValues(context).height * .004,
          ),
          Flexible(
            child: SvgPicture.asset(
              image,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(
            height: MediaQueryValues(context).height * .002,
          ),
          Text(
            description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              color: KColors.greyColorWithNoOpacity,
                  fontSize: (MediaQueryValues(context).height > 600 && MediaQueryValues(context).width > 500)
                      ? 22.sp
                      : ((MediaQueryValues(context).width + MediaQueryValues(context).height) / 2) * .03.sp,
                ),
          ),
          SizedBox(
            height: MediaQueryValues(context).height * .001,
          ),
        ]);
  }
}
