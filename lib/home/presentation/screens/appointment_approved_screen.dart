import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/widgets/button.dart';
import 'package:wqty/schedule/presentation/controller/cuibit/schedule_cubit.dart';

class AppointmentApprovedScreen extends StatelessWidget {
  final int appointmentId;
  final int? newAppointmentId;

  const AppointmentApprovedScreen({required this.appointmentId,this.newAppointmentId, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: KSize.screenWidth > 400
                ? 24
                : KSize.getProportionateScreenWidth(24)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(
              flex: 2,
            ),
            Text(
              KString.approvedConfirmAppointment,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontSize: KSize.screenWidth > 400
                        ? 26
                        : KSize.getProportionateScreenWidth(26),
                    color: KColors.blackColorWithNotOpacity,
                  ),
            ),
            SizedBox(
              height: KSize.getProportionateScreenHeight(15),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: KSize.screenWidth > 400
                      ? 32
                      : KSize.getProportionateScreenWidth(32)),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(children: [
                  TextSpan(
                    text: KString.approvedConfirmAppointmentId,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: KSize.screenWidth > 400
                            ? 14
                            : KSize.getProportionateScreenWidth(14),
                        color: KColors.appointmentColor,
                        height: 1.3),
                  ),
                  TextSpan(
                    text: appointmentId.toStringAsFixed(0),
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: KSize.screenWidth > 400
                            ? 14
                            : KSize.getProportionateScreenWidth(14),
                        color: KColors.blackColorWithNotOpacity,
                        height: 1.7),
                  )
                ]),
              ),
            ),
            SizedBox(
              height: KSize.getProportionateScreenHeight(15),
            ),
            image(),
            const Spacer(),
            ButtonHome(
                state: "",
                child: const Text(KString.approvedConfirmAppointmentButton),
                onPressed: ()async {
                  if(newAppointmentId != null){
                    ScheduleCubit.get(context).cancelSchedule(newAppointmentId!);
                  }
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }),
            SizedBox(
              height: KSize.getProportionateScreenHeight(15),
            ),
          ],
        ),
      ),
    );
  }

  Widget image() {
    return Expanded(
      flex: 4,
      child: Image.asset(
        KString.approvedConfirmAppointmentImage,
        fit: BoxFit.fitWidth,
      ),
    );
  }
}
