import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/home/presentation/screens/bottomNavigation_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';
import 'package:wqty/home/presentation/screens/home_screen.dart';

class AppointmentApprovedScreen extends StatelessWidget {
  const AppointmentApprovedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(),
            Text(
              "Appointment Approved!",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.subtitle1!.copyWith(
                fontSize: 26,
                color: KColors.blackColorWithNotOpacity,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            RichText(
              textAlign:TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Your appointment is confirmed your id is ",
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 14,
                      color: KColors.appointmentColor,
                    ),

                  ),
                  TextSpan(
                    text: "789756",
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 14,
                      color: KColors.blackColorWithNotOpacity,
                    ),

                  )
                ]
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Image.asset("assets/images/approved.png"),
           const Spacer(),
            ButtonHome(
                state: "", child: Text("Back to home"), onPressed: () {
                  KConstant.navigateToNextScreen(context, const BottomNavigationScreen());
            }),
            const SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
    );
  }
}
