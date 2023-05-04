import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class tee extends StatelessWidget {
  const tee({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height:100.h,
        color: Colors.red,
          child: Text("hello",style: TextStyle(fontSize: 20.sp),),
        ),
      ),
    );
  }
}
