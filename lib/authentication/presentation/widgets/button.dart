import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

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
    return Container(
      height: 50,
      width: double.infinity,
      // width: 310,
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
