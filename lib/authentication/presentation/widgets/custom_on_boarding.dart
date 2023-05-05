import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';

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
    Size size = MediaQuery.of(context).size;

    return Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontSize: (size.height > 600 && size.width > 500)
                      ? 35
                      : ((size.width + size.height )/ 2) * .05,
                ),
          ),
          SizedBox(
            height: size.height * .004,
          ),
          Flexible(
            child: Image.asset(
              image,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(
            height: size.height * .002,
          ),
          Text(
            description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
                  fontSize: (size.height > 600 && size.width > 500)
                      ? 22
                      : ((size.width + size.height) / 2) * .03,
                ),
          ),
          SizedBox(
            height: size.height * .001,
          ),
        ]);
  }
}
