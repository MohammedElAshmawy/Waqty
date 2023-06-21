import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/screens/make_appointment_screen.dart';
import 'package:wqty/schedule/domain/entities/schedule.dart';
import 'package:wqty/schedule/presentation/controller/cuibit/schedule_cubit.dart';
import 'package:wqty/schedule/presentation/controller/state/schedule_state.dart';
import 'package:wqty/schedule/presentation/screens/schedule_details_screen.dart';

class ScheduleBody extends StatelessWidget {
  const ScheduleBody({Key? key}) : super(key: key);

  @override

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 18.0, right: 18.0, top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          slotsContainers(context),
          SizedBox(
            height: KSize.getProportionateScreenHeight(25),
          ),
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
            width: KSize.getProportionateScreenWidth(10),
          ),
          completedWidget(context),
          SizedBox(
            width: KSize.getProportionateScreenWidth(10),
          ),
          canceledWidget(context),
        ],
      ),
    );
  }

  GestureDetector upcomingWidget(BuildContext context) {
    return GestureDetector(
        onTap: () {
          ScheduleCubit.get(context).changeStateOfAppointment(0);
          ScheduleCubit.get(context).getAllSchedules();
        },
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) {
            return current is OnChangedStateAppointmentState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return slotsContainer(context, KString.scheduleUpcoming,
                ScheduleCubit.get(context).numberOfState == 0);
          },
        ));
  }

  GestureDetector completedWidget(BuildContext context) {
    return GestureDetector(
        onTap: () {
          ScheduleCubit.get(context).changeStateOfAppointment(1);
          ScheduleCubit.get(context).getAllSchedules();

        },
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) {
            return current is OnChangedStateAppointmentState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return slotsContainer(context, KString.scheduleCompleted,
                ScheduleCubit.get(context).numberOfState == 1);
          },
        ));
  }

  GestureDetector canceledWidget(BuildContext context) {
    return GestureDetector(
        onTap: () {
          ScheduleCubit.get(context).changeStateOfAppointment(2);
          ScheduleCubit.get(context).getAllSchedules();

        },
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          buildWhen: (previous, current) {
            return current is OnChangedStateAppointmentState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return slotsContainer(context, KString.scheduleCanceled,
                ScheduleCubit.get(context).numberOfState == 2);
          },
        ));
  }

  Container slotsContainer(BuildContext context, String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color:
            isSelected ? KColors.blackColorWithNotOpacity : KColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
          child: Text(text,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: KSize.screenWidth > 400
                        ? 14
                        : KSize.getProportionateScreenWidth(14),
                    color: isSelected ? KColors.whiteColor : KColors.blackColor,
                  ))),
    );
  }
///
  ///
  ///
  ///
  SizedBox scheduleDataWidget(BuildContext context) {
    print(KSize.screenWidth);
    print(KSize.screenHeight);
    return SizedBox(
      child: BlocConsumer<ScheduleCubit, ScheduleState>(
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
              : state is OnGetAllSchedulesErrorState
                  ? const Text("something wrong yet")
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
                              ? KString.scheduleUpcoming
                              : ScheduleCubit.get(context).numberOfState == 1
                                  ? KString.scheduleCompleted
                                  : KString.scheduleCanceled)
                      : Scrollbar(
                          child: ListView.separated(
                              shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              separatorBuilder: (context, index) {
                                return SizedBox(
                                  height:
                                      KSize.getProportionateScreenHeight(15),
                                );
                              },
                              itemBuilder: (context, index) {
                                return buildProvider(context, items[index]);
                              },
                              itemCount: items.length),
                        );
        },
      ),
    );
  }

  Column noScheduleWidget(BuildContext context,String scheduleType) {
    return Column(
      children: [
        const Spacer(),
        Center(
          child: Flexible(
            child: Image.asset("assets/images/no_item.png"),
          ),
        ),
        SizedBox(
          height: KSize.getProportionateScreenHeight(20)),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: KSize.screenWidth > 400
                      ? 12
                      : KSize.getProportionateScreenWidth(12),
                  height: 1.4,
              color: KColors.blackColorWithNotOpacity,
            ),
            children:  [
              textSpanWidget("Ready ",KColors.greenColor),
              textSpanWidget("to book?\n No ",null),
              textSpanWidget(scheduleType,KColors.errorColor),
              textSpanWidget(" appointments yet.\n",null),
              textSpanWidget("Start ",KColors.greenColor),
              textSpanWidget("scheduling and make the most of your time!",null),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
      ],
    );
  }

  TextSpan textSpanWidget(String text,Color? color) {
    return TextSpan(
      text: text,
      style: TextStyle(
        color: color,
      ),
    );
  }

  Widget buildProvider(context,Schedule item) {
    return GestureDetector(
      onTap: () async {
        ScheduleCubit.get(context).getScheduleDetailsById(item.appointment.id);
        KConstant.navigateToNextScreen(context, const ScheduleDetailsScreen());
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: KSize.getProportionateScreenWidth(20),
          vertical: KSize.getProportionateScreenWidth(20),
        ),
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            providerDataAndTurnWidget(context,item),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            dateAndTimeTextWidget(context),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            rowOfDateAndTimeWidget(context,item),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            rowOfCanceledAndRescheduleWidget(context,item),
          ],
        ),
      ),
    );
  }

  Row providerDataAndTurnWidget(BuildContext context,Schedule item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[300],
          radius: KSize.screenWidth > 400
              ? 25
              : KSize.screenWidth > 350
                  ? 23
                  : 17,
          backgroundImage:
          item.provider.image == null ? null : NetworkImage(item.provider.image!)),
        SizedBox(width: KSize.screenWidth * .77 * .07),
        providerData(context,item),
        const Spacer(),
        turnWidget(context,item),
      ],
    );
  }

  Column providerData(BuildContext context,Schedule item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        providerName(context,item),
        SizedBox(height: KSize.getProportionateScreenHeight(5)),
        providerMajor(context,item),
      ],
    );
  }

  SizedBox providerName(BuildContext context,Schedule item) {
    return SizedBox(
      width: KSize.screenWidth * .77 * .4,
      child: Text(
        item.provider.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 18
                  : KSize.getProportionateScreenWidth(18),
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  Row providerMajor(BuildContext context,Schedule item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          item.provider.specialist,
          maxLines: 1,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 14
                  : KSize.getProportionateScreenWidth(14),
              color: KColors.greyColorWithNotOpacityThink),
        ),
        SizedBox(
          width: KSize.screenWidth * .77 * .05,
        ),
        Text(
          item.provider.rate == null
              ? "0"
              : item.provider.rate!.toStringAsFixed(1),
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? 12
                    : KSize.getProportionateScreenWidth(12),
                color: KColors.greenColor,
              ),
        ),
        Icon(
          Icons.star,
          color: KColors.greenColor,
          size: KSize.screenWidth > 400 ? 15 : 10,
        ),
      ],
    );
  }

  Container turnWidget(BuildContext context,Schedule item) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: KColors.greenColor,
          )),
      child: SizedBox(
        width: item.appointment.rank.toString().length > 2 ? KSize.screenWidth * .77 * .12 : null,
        child: Text(
          item.appointment.rank.toString(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? 16
                    : KSize.getProportionateScreenWidth(16),
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
      ),
    );
  }

  Text dateAndTimeTextWidget(context) {
    return Text(
      KString.providersDateAndTimeText,
      style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(16),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Row rowOfDateAndTimeWidget(context,Schedule item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        dateAndTimeWidget(context,item.appointment.date.toString(), true),
        SizedBox(
          width: KSize.getProportionateScreenWidth(20),
        ),
        dateAndTimeWidget(context, item.appointment.time, false),
      ],
    );
  }

  Widget dateAndTimeWidget(context, String text, bool isDate) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      decoration: BoxDecoration(
        color: KColors.popularTimeColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isDate
                ? Icons.calendar_month_rounded
                : Icons.access_time_filled_outlined,
            size: KSize.screenWidth > 400 ? 20 : KSize.screenWidth * .77 * .055,
            color: KColors.greyColorWithNotOpacityThink,
          ),
          SizedBox(width: KSize.screenWidth * .77 * .025),
          SizedBox(
            width: KSize.screenWidth * .77 * .47 * .5,
            child: FittedBox(
              child: Text(
                text,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: KColors.greyColorWithNotOpacityThink,
                      fontSize: KSize.screenWidth > 400
                          ? 10
                          : KSize.getProportionateScreenWidth(10),
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget rowOfCanceledAndRescheduleWidget(context,Schedule  item) {
    ///
    ///upcoming
    ///canceled
    ///completed
    return BlocConsumer<ScheduleCubit, ScheduleState>(
      buildWhen: (previous, current){
        return current is OnChangedStateAppointmentState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return ScheduleCubit.get(context).numberOfState == 0
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 1,
                    child: canceledOrRescheduleButtonWidget(context, true,0,item),
                  ),
                  Flexible(
                      flex: 1,
                      child: canceledOrRescheduleButtonWidget(context, false,0,item)),
                ],
              )
            : ScheduleCubit.get(context).numberOfState == 1
                ? canceledOrRescheduleButtonWidget(context, null,1,item)
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        flex: 1,
                        child: canceledOrRescheduleButtonWidget(context, true,2,item),
                      ),
                      Flexible(
                          flex: 1,
                          child:
                              canceledOrRescheduleButtonWidget(context, false,2,item)),
                    ],
                  );
      },
    );
  }

  Widget canceledOrRescheduleButtonWidget(context, bool? isCanceled,int numOfState,Schedule item) {
    return SizedBox(
      width: KSize.screenWidth*.38,
      child: ElevatedButton(
        onPressed: () async{
          ///
          ///
          if(isCanceled == null ){
            ///write review
          }else if(numOfState == 0 && isCanceled){
            ScheduleCubit.get(context).cancelSchedule(item.appointment.id);
          }else if(numOfState == 0 && !isCanceled){
            ///
            ///
            ///
            ///
            ///

           await HomeCubit.get(context).getProviderDetails(item.provider.id);
           HomeCubit.get(context).onSelectedDay(DateTime.now());
           HomeCubit.get(context).getSlotsAndTime(
               "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");

          int oldUpcomingSchedules= ScheduleCubit.get(context).upcomingSchedules.length;

           print("oldUpcomingSchedules $oldUpcomingSchedules");

          await Navigator.of(context).push(MaterialPageRoute(builder: (context) =>const MakeAppointmentScreen()));

          print("after return ");
             int newUpcomingSchedules= ScheduleCubit.get(context).upcomingSchedules.length;
             print("newUpcomingSchedules $newUpcomingSchedules");
             if(oldUpcomingSchedules != newUpcomingSchedules){
               print(oldUpcomingSchedules);
               print(oldUpcomingSchedules);
               // ScheduleCubit.get(context).cancelSchedule(item.appointment.id);
             }

          }else if(numOfState == 2 && isCanceled){
            /// write review
            // HomeCubit.get(context).addReview()

          }else{
            ///re-book
          }
        },
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(
            isCanceled ==true? KColors.scheduleCancelColor : KColors.greenColor,
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
        child: FittedBox(
          child: Text(
            isCanceled == null ||(numOfState == 2 && isCanceled)
                ? KString.scheduleButtonWriteReview
                : numOfState == 0 && isCanceled
                    ? KString.scheduleButtonCancel
                    : numOfState == 0 && !isCanceled
                        ? KString.scheduleButtonReschedule
                            : KString.scheduleButtonRebook,

            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: KSize.screenWidth > 400
                      ? 14
                      : KSize.getProportionateScreenWidth(14),

                  color: KColors.blackColorWithNotOpacity,
                ),
          ),
        ),
      ),
    );
  }


}
