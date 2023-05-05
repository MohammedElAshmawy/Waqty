import 'package:flutter/material.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/utils/app_constant.dart';

class ss extends StatelessWidget {
  const ss({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          child: Text("ggg"),
          onPressed: (){
            AuthenticationCubit.get(context).startTimer();
            KConstant.navigateToNextScreen(context, VerificationScreen(
              register: true,
              name: "ahmed",
              email: "ahmed@gmail.com",
              code: 99,
            ),);
          },
        ),
      ),
    );
  }
}
