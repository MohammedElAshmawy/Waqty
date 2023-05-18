import 'package:flutter/material.dart';

class LocationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(6.14214, 34.4264);
    path_0.cubicTo(-1.66835, 26.616, -1.66835, 13.9527, 6.14214, 6.14217);
    path_0.lineTo(6.14214, 6.14217);
    path_0.cubicTo(13.9526, -1.66832, 26.6159, -1.66832, 34.4264, 6.14217);
    path_0.lineTo(34.4264, 6.14217);
    path_0.cubicTo(42.2369, 13.9527, 42.2369, 26.616, 34.4264, 34.4264);
    path_0.lineTo(20.2843, 48.5686);
    path_0.lineTo(6.14214, 34.4264);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Color(0xffFAFAFF).withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
