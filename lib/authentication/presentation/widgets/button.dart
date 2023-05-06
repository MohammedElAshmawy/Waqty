import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:wqty/core/utils/app_size.dart';

class Button extends StatelessWidget {
  final String state;
  final Widget child;
 final Function onPressed;

   const Button({
    Key? key,
     required this.state,
    required this.child,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: KSize.screenWidth>400? 50: KSize.getProportionateScreenHeight(50),
      width: KSize.screenWidth>400?KSize.getProportionateScreenWidth(200):double.infinity,
      child: ElevatedButton(
        style: state == "OnLoadingState" ? ButtonStyle(
          elevation: MaterialStateProperty.all(0),
          backgroundColor: MaterialStateProperty.all(HexColor("A0FFD7")),
        ):null,
        onPressed: () => onPressed(),
        child: child,
      ),
    );
  }
}
