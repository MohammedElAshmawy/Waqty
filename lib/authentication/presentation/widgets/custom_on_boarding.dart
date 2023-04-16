
import 'package:flutter/material.dart';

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
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headline2,
            ),
          ),
        ),
        Expanded(
            flex: 1,
            child: SizedBox(
              height: 01,
            )),
        Expanded(
          flex: 6,
          child: Image.asset(
            image,
          ),
        ),
        Expanded(
            flex: 1,
            child: SizedBox(
              height: 01,
            )),
        Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsets.only(
              // top: 18.0,
              left: 20,
              right: 20,
            ),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headline1,
            ),
          ),
        ),
      ],
    );
  }
}