import 'package:flutter/material.dart';
import 'package:wqty/home/presentation/widgets/error_widget.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ErrorShape(),
    );
  }
}
