import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wqty/authentication/presentation/Widgets/text_field.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';

class ss extends StatelessWidget {
   ss({Key? key}) : super(key: key);
   final GlobalKey<FormState> gg = GlobalKey();

   @override
  Widget build(BuildContext context) {
     KSize().init(context);

     return Scaffold(
      body: Center(
        child: SizedBox(
          height: 20,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Text("hello"),
                Text("hello"),
                Text("hello"),
                Text("hello"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
