import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/screens/make_appointment_screen.dart';
import 'package:wqty/features/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/features/schedule/domain/entities/schedule.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';
import 'package:wqty/features/schedule/presentation/controller/state/schedule_state.dart';
import 'package:wqty/features/schedule/presentation/screens/schedule_details_screen.dart';

class ScheduleBody extends StatelessWidget {
  const ScheduleBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 24.0.w, right: 24.0.w, top: 30.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          slotsContainers(context),
          Expanded(child: scheduleDataWidget(context)),
        ],
      ),
    );
  }

  Widget slotsContainers(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          upcomingWidget(context),
          SizedBox(
            width: 10.w,
          ),
          completedWidget(context),
          SizedBox(
            width: 10.w,
          ),
          canceledWidget(context),
        ],
      ),
    );
  }

  GestureDetector upcomingWidget(BuildContext context) {
    return GestureDetector(
        onTap: () {
          if(MyConnectivity.isOnline()){
            ScheduleCubit.get(context).changeStateOfAppointment(0);
            ScheduleCubit.get(context).getAllSchedules();
          }else{
            KConstant.toast(AppStrings.errorToast);
          }

        },
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) {
            return current is OnChangedStateAppointmentState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return slotsContainer(context, AppStrings.scheduleUpcoming,
                ScheduleCubit.get(context).numberOfState == 0);
          },
        ));
  }

  GestureDetector completedWidget(BuildContext context) {
    return GestureDetector(
        onTap: () {
          if (MyConnectivity.isOnline()) {
            ScheduleCubit.get(context).changeStateOfAppointment(1);
            ScheduleCubit.get(context).getAllSchedules();
          } else {
            KConstant.toast(AppStrings.errorToast);
          }
        },
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) {
            return current is OnChangedStateAppointmentState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return slotsContainer(context, AppStrings.scheduleCompleted,
                ScheduleCubit.get(context).numberOfState == 1);
          },
        ));
  }

  GestureDetector canceledWidget(BuildContext context) {
    return GestureDetector(
        onTap: () {
          if (MyConnectivity.isOnline()) {
            ScheduleCubit.get(context).changeStateOfAppointment(2);
            ScheduleCubit.get(context).getAllSchedules();
          } else {
            KConstant.toast(AppStrings.errorToast);
          }

        },
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) {
            return current is OnChangedStateAppointmentState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return slotsContainer(context, AppStrings.scheduleCanceled,
                ScheduleCubit.get(context).numberOfState == 2);
          },
        ));
  }

  Container slotsContainer(BuildContext context, String text, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color:
            isSelected ? KColors.blackColorMediumSize : KColors.whiteColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Center(
          child: Text(text,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 14.sp,
                    color: isSelected ? KColors.whiteColor : KColors.blackColor,
                  ))),
    );
  }

  Widget scheduleDataWidget(BuildContext context) {
    return BlocConsumer<ScheduleCubit, ScheduleState>(
      buildWhen: (previous, current) {
        return current is OnGetAllSchedulesLoadingState ||
            current is OnGetAllSchedulesErrorState ||
            current is OnGetAllSchedulesSuccessState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        List<Schedule> items = ScheduleCubit.get(context).numberOfState == 0
            ? ScheduleCubit.get(context).upcomingSchedules
            : ScheduleCubit.get(context).numberOfState == 1
                ? ScheduleCubit.get(context).completedSchedules
                : ScheduleCubit.get(context).canceledSchedules;
        return state is OnGetAllSchedulesLoadingState
            ? Center(
                child: CircularProgressIndicator(
                color: KColors.blackColor,
              ))
            : (state is OnGetAllSchedulesErrorState || state is OnGetAllSchedulesCatchErrorState)
                ? noScheduleWidget(
                    context,
                    ScheduleCubit.get(context).numberOfState == 0
                        ? AppStrings.scheduleUpcoming
                        : ScheduleCubit.get(context).numberOfState == 1
                            ? AppStrings.scheduleCompleted
                            : AppStrings.scheduleCanceled)
                : (ScheduleCubit.get(context).numberOfState == 0 &&
                            ScheduleCubit.get(context)
                                .upcomingSchedules
                                .isEmpty) ||
                        (ScheduleCubit.get(context).numberOfState == 1 &&
                            ScheduleCubit.get(context)
                                .completedSchedules
                                .isEmpty) ||
                        (ScheduleCubit.get(context).numberOfState == 2 &&
                            ScheduleCubit.get(context)
                                .canceledSchedules
                                .isEmpty)
                    ? noScheduleWidget(
                        context,
                        ScheduleCubit.get(context).numberOfState == 0
                            ? AppStrings.scheduleUpcoming
                            : ScheduleCubit.get(context).numberOfState == 1
                                ? AppStrings.scheduleCompleted
                                : AppStrings.scheduleCanceled)
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        separatorBuilder: (context, index) {
                          if (index != 0) {
                            return SizedBox(
                              height: 30.h,
                            );
                          }
                          return const SizedBox();
                        },
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return SizedBox(
                              height: 30.h,
                            );
                          } else {
                            return buildProvider(context, items[index - 1]);
                          }
                        },
                        itemCount: items.length + 1);
      },
    );
  }

  Widget noScheduleWidget(BuildContext context, String scheduleType) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Flexible(child: Image.asset(ImageAsset.noScheduleImage)),
        SizedBox(height: 20.h),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: MediaQuery.of(context).size.height > 280
                      ? 12.sp
                      : MediaQuery.of(context).size.height > 260
                          ? 5.sp
                          : 3.sp,
                  height: 1.4.h,
                  color: KColors.blackColorMediumSize,
                ),
            children: [
              textSpanWidget(AppStrings.noScheduleReady, KColors.greenColor),
              textSpanWidget(AppStrings.noScheduleToBook, null),
              textSpanWidget(scheduleType, KColors.errorColor),
              textSpanWidget(AppStrings.noScheduleAppointment, null),
              textSpanWidget(AppStrings.noScheduleStart, KColors.greenColor),
              textSpanWidget(AppStrings.noScheduleMakeNew, null),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
      ],
    );
  }

  TextSpan textSpanWidget(String text, Color? color) {
    return TextSpan(
      text: text,
      style: TextStyle(
        color: color,
      ),
    );
  }

  Widget buildProvider(context, Schedule item) {
    return GestureDetector(
      onTap: () async {
        if (MyConnectivity.isOnline()) {
          if (item.appointment.status.toInt() != -1) {
            ScheduleCubit.get(context)
                .getScheduleDetailsById(item.appointment.id);
            KConstant.navigateToNextScreen(
                context, const ScheduleDetailsScreen());
          }
        } else {
          KConstant.toast(AppStrings.errorToast);
        }

      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 20.h,
        ),
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            providerDataAndTurnWidget(context, item),
            SizedBox(
              height: 15.h,
            ),
            dateAndTimeTextWidget(context),
            SizedBox(
              height: 10.h,
            ),
            rowOfDateAndTimeWidget(context, item),
            SizedBox(
              height: 20.h,
            ),
            rowOfCanceledAndRescheduleWidget(context, item),
          ],
        ),
      ),
    );
  }

  Row providerDataAndTurnWidget(BuildContext context, Schedule item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
            backgroundColor: Colors.grey[300],
            radius: 25.r,
            backgroundImage: item.provider.image == null
                ? null
                : NetworkImage(item.provider.image!)),
        SizedBox(width: 15.w),
        providerData(context, item),
        const Spacer(),
        turnWidget(context, item),
      ],
    );
  }

  Column providerData(BuildContext context, Schedule item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        providerName(context, item),
        SizedBox(height: 5.h),
        providerMajor(context, item),
      ],
    );
  }

  SizedBox providerName(BuildContext context, Schedule item) {
    return SizedBox(
      width: 140.w,
      child: Text(
        item.provider.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: 18.sp,
              color: KColors.blackColorMediumSize,
            ),
      ),
    );
  }

  Row providerMajor(BuildContext context, Schedule item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          item.provider.specialist,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 14.sp, color: KColors.greyColorWithNotOpacityThink),
        ),
        SizedBox(width: 10.w),
        Text(
          item.provider.rate == null
              ? "0"
              : item.provider.rate!.toStringAsFixed(1),
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 12.sp,
                color: KColors.greenColor,
              ),
        ),
        Icon(
          Icons.star,
          color: KColors.greenColor,
          size: 12.r,
        ),
      ],
    );
  }

  Container turnWidget(BuildContext context, Schedule item) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: KColors.greenColor,
          )),
      child: SizedBox(
        width: item.appointment.rank.toString().length > 2 ? 35.w : null,
        child: Text(
          item.appointment.rank.toString(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 16.sp,
                color: KColors.blackColorMediumSize,
              ),
        ),
      ),
    );
  }

  Text dateAndTimeTextWidget(context) {
    return Text(
      AppStrings.providersDateAndTimeText,
      style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Row rowOfDateAndTimeWidget(context, Schedule item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        dateAndTimeWidget(context, item.appointment.date.toString(), true),
        SizedBox(
          width: 20.w,
        ),
        dateAndTimeWidget(context, item.appointment.time, false),
      ],
    );
  }

  Widget dateAndTimeWidget(context, String text, bool isDate) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: KColors.popularTimeColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isDate
                ? Icons.calendar_month_rounded
                : Icons.access_time_filled_outlined,
            size: 12.w,
            color: KColors.greyColorWithNotOpacityThink,
          ),
          SizedBox(width: 10.w),
          Text(
            text,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: KColors.greyColorWithNotOpacityThink,
                  fontSize: 10.sp,
                ),
          ),
        ],
      ),
    );
  }

  Widget rowOfCanceledAndRescheduleWidget(context, Schedule item) {
    return BlocConsumer<ScheduleCubit, ScheduleState>(
      buildWhen: (previous, current) {
        return current is OnChangedStateAppointmentState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return ScheduleCubit.get(context).numberOfState == 0
            ? Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: canceledOrRescheduleButtonWidget(
                        context, true, 0, item),
                  ),
                  SizedBox(
                    width: 20.w,
                  ),
                  Flexible(
                      flex: 1,
                      child: canceledOrRescheduleButtonWidget(
                          context, false, 0, item)),
                ],
              )
            : ScheduleCubit.get(context).numberOfState == 1
                ? canceledOrRescheduleButtonWidget(context, null, 1, item)
                : Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: canceledOrRescheduleButtonWidget(
                            context, true, 2, item),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      Flexible(
                          flex: 1,
                          child: canceledOrRescheduleButtonWidget(
                              context, false, 2, item)),
                    ],
                  );
      },
    );
  }

  Widget canceledOrRescheduleButtonWidget(
      context, bool? isCanceled, int numOfState, Schedule item) {
    return SizedBox(
      width: 135.w,
      height: 40.h,
      child: ElevatedButton(
        onPressed: () async {
          if(MyConnectivity.isOnline()){
            if (isCanceled == null || (numOfState == 2 && isCanceled)) {
              HomeCubit.get(context).clearReview();
              await HomeCubit.get(context).getProviderDetails(item.provider.id);
              KConstant.navigateToNextScreen(context, const WriteReviewScreen());
            } else if (numOfState == 0 && isCanceled) {
              ScheduleCubit.get(context).cancelSchedule(item.appointment.id);
            } else if (numOfState == 0 && !isCanceled) {
              HomeCubit.get(context).clearAppointmentData();
              await HomeCubit.get(context).getProviderDetails(item.provider.id);
              HomeCubit.get(context).changeMonthOnSelectedDay(DateTime.now());
              HomeCubit.get(context).getSlotsAndTime(
                  "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => MakeAppointmentScreen(
                    newAppointmentID: item.appointment.id,
                  )));
            } else if (numOfState == 2 && !isCanceled) {
              HomeCubit.get(context).clearAppointmentData();
              await HomeCubit.get(context).getProviderDetails(item.provider.id);
              HomeCubit.get(context).changeMonthOnSelectedDay(DateTime.now());
              HomeCubit.get(context).getSlotsAndTime(
                  "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => MakeAppointmentScreen(
                    newAppointmentID: item.appointment.id,
                  )));
            }
          }else{
            KConstant.toast(AppStrings.errorToast);
          }

        },
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(
            isCanceled == true
                ? KColors.scheduleCancelColor
                : KColors.greenColor,
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0.r),
            ),
          ),
        ),
        child: FittedBox(
          child: Text(
            isCanceled == null || (numOfState == 2 && isCanceled)
                ? AppStrings.scheduleButtonWriteReview
                : numOfState == 0 && isCanceled
                    ? AppStrings.scheduleButtonCancel
                    : numOfState == 0 && !isCanceled
                        ? AppStrings.scheduleButtonReschedule
                        : AppStrings.scheduleButtonRebook,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 14.sp,
                  color: KColors.blackColorMediumSize,
                ),
          ),
        ),
      ),
    );
  }
}
