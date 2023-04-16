import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class ButtonHome extends StatelessWidget {
  final String state;
  final Widget child;
 final Function onPressed;

   const ButtonHome({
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
