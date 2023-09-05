import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/widgets/button.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';

class AppointmentApprovedScreen extends StatelessWidget {
  final NetworkInfo networkInfo;
  final int appointmentId;
  final int? newAppointmentId;

  AppointmentApprovedScreen({required this.appointmentId,this.newAppointmentId, super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(flex:2),
                appointmentApprovedTextWidget(context),
                SizedBox(height: 15.h),
                appointmentIdWidget(context),
                SizedBox(height: 30.h),
                image(),
                const Spacer(flex: 2,),
              ],
            ),
            buttonBackToHomeWidget(context),
          ],
        ),

      ),
    );
  }

  Text appointmentApprovedTextWidget(BuildContext context) {
    return Text(
      AppStrings.approvedConfirmAppointment,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 26.sp,
        color: KColors.blackColorMediumSize,
      ),
    );
  }

  Padding appointmentIdWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 25.w,
      ),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(children: [
          TextSpan(
            text: AppStrings.approvedConfirmAppointmentId,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 14.sp, color: KColors.resentInColor, height: 1.3),
          ),
          TextSpan(
            text: appointmentId.toStringAsFixed(0),
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 14.sp,
                color: KColors.blackColorMediumSize,
                height: 1.7),
          )
        ]),
      ),
    );
  }

  Widget image() {
    return Expanded(
      flex: 4,
      child: Image.asset(
        ImageAsset.approvedConfirmAppointmentImage,
        fit: BoxFit.fitWidth,
      ),
    );
  }

  Align buttonBackToHomeWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 30.h),
        child: ButtonHome(
            state: "",
            child: const Text(AppStrings.approvedConfirmAppointmentButton),
            onPressed: ()async {
              if(await networkInfo.isOnline){
                if(context.mounted){
                  if(newAppointmentId != null){
                    ScheduleCubit.get(context).cancelSchedule(newAppointmentId!);
                  }
                  HomeCubit.get(context).clearAppointmentData();
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }else{
                  return;
                }
              }else{
                if(context.mounted){
                  KConstant.errorAlertDialog(context,ImageAsset.networkErrorImage,AppStrings.netWorkErrorText,null);
                }else{
                  return;
                }
              }
            }),
      ),
    );
  }
}
