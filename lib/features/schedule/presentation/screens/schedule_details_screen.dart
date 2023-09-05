import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';
import 'package:wqty/features/schedule/presentation/controller/state/schedule_state.dart';

class ScheduleDetailsScreen extends StatelessWidget {
  const ScheduleDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: BlocBuilder<ScheduleCubit, ScheduleState>(
        buildWhen:(previous, current){
          return current is OnGetScheduleDetailsLoadingState ||
              current is OnGetScheduleDetailsErrorState ||
              current is OnGetScheduleDetailsSuccessState||
              current is OnGetScheduleDetailsCatchErrorState;
        } ,
        builder: (context, state) {
          if(state is OnGetScheduleDetailsLoadingState){
            return Center(
              child: CircularProgressIndicator(
                color: KColors.blackColorMediumSize,
              ),
            );
          }else if(state is OnGetScheduleDetailsCatchErrorState ||
              state is OnGetScheduleDetailsErrorState){
            return Center(
              child: Icon(
                Icons.network_check_outlined,
                color: KColors.blackColorMediumSize,
              ),
            );
          }else{
            return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    backgroundColor: KColors.backgroundColor,
                    surfaceTintColor: KColors.backgroundColor,
                    shadowColor: KColors.backgroundColor,
                    elevation: 0,
                    pinned: true,
                    leading: IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.black,
                        size:15.w,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    expandedHeight: 300.h,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Image.network(
                        ScheduleCubit.get(context).scheduleDetails.provider.image!,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (BuildContext context, index) {
                        return scheduleDetailsWidget(context);
                      },
                      childCount: 1,
                    ),
                  )
                ]);
          }
        },
      ),
    );
  }

  Padding scheduleDetailsWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 25.h),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
        providerNameWidget(context),
        SizedBox(height: 5.h),
        providerMajorWidget(context),
        SizedBox(height: 30.h),
        rowOfDataWidget(context, AppStrings.scheduleDetailsDate, ScheduleCubit.get(context).scheduleDetails.appointment.date),
        dividerWidget(),
        rowOfDataWidget(context, AppStrings.scheduleDetailsSlots, KConstant.getTimeOfDay(int.parse(ScheduleCubit.get(context).scheduleDetails.appointment.time.split(":")[0]))),
        dividerWidget(),
        rowOfDataWidget(context, AppStrings.scheduleDetailsTime, ScheduleCubit.get(context).scheduleDetails.appointment.time),
        dividerWidget(),
        rowOfDataWidget(context, AppStrings.scheduleDetailsTurn, ScheduleCubit.get(context).scheduleDetails.appointment.rank.toString()),
        dividerWidget(),
        rowOfDataWidget(context, AppStrings.scheduleDetailsCurrentAppointment, ScheduleCubit.get(context).scheduleDetails.appointment.current.toString()),
        dividerWidget(),
        SizedBox(height: 20.h),
        waitingTimeTextWidget(context),
        SizedBox(height:15.h),
        waitingTimeWidget(context),
      ]),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      ScheduleCubit.get(context).scheduleDetails.provider.name,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
        ScheduleCubit.get(context).scheduleDetails.provider.specialist,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.resentInColor,
          ),
    );
  }

  Widget rowOfDataWidget(BuildContext context,String title,String data) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            flex: 2,
            child: Text(
                title,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 18.sp,
                    color: KColors.blackColorMediumSize,
              ),
            ),
          ),
          Flexible(
            child: Text(
              data,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.resentInColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Divider dividerWidget() {
    return Divider(
      color: KColors.greyOfWhite,
    );
  }

  Text waitingTimeTextWidget(BuildContext context) => Text(
        AppStrings.scheduleDetailsWaitingTime,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 16.sp,
              color: KColors.resentInColor,
            ),
      );

  Text waitingTimeWidget(BuildContext context,) => Text(
     KConstant.convertSecondsToTime(ScheduleCubit.get(context).scheduleDetails.appointment.waitingTime!),
    style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 20.sp,
              color: KColors.blackColorMediumSize,
    ),
  );
}
