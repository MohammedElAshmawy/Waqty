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
      height: (KSize.screenWidth > 500 && KSize.screenHeight > 550)
          ? 50
          : KSize.getProportionateScreenHeight(55),
      width: KSize.screenWidth > 500
          ? KSize.getProportionateScreenWidth(200)
          : double.infinity,
      child: ElevatedButton(
        style: state == "OnLoadingState"
            ? ButtonStyle(
                textStyle: MaterialStateProperty.all(
                  TextStyle(
                    fontSize: (KSize.screenWidth > 400 &&
                            KSize.screenHeight > 550)
                        ? 16
                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
                  ),
                ),
                elevation: MaterialStateProperty.all(0),
                backgroundColor: MaterialStateProperty.all(HexColor("A0FFD7")),
              )
            : ButtonStyle(
                textStyle: MaterialStateProperty.all(
                  TextStyle(
                    fontSize: (KSize.screenWidth > 400 &&
                            KSize.screenHeight > 550)
                        ? 16
                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .033,
                  ),
                ),
              ),
        onPressed: () => onPressed(),
        child: child,
      ),
    );
  }
}
