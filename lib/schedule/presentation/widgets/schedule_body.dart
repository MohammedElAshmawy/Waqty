import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/schedule/presentation/controller/cuibit/schedule_cubit.dart';
import 'package:wqty/schedule/presentation/controller/state/schedule_state.dart';
import 'package:wqty/schedule/presentation/screens/schedule_details_screen.dart';

class ScheduleBody extends StatelessWidget {
  const ScheduleBody({Key? key}) : super(key: key);

  @override

  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 18.0, right: 18.0, top: 24),
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          slotsContainers(context),
          SizedBox(
            height: KSize.getProportionateScreenHeight(20),
          ),
          scheduleDataWidget(),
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
            width: KSize.getProportionateScreenWidth(15),
          ),
          completedWidget(context),
          SizedBox(
            width: KSize.getProportionateScreenWidth(15),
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
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color:
            isSelected ? KColors.blackColorWithNotOpacity : KColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
          child: Text(text,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 14,
                    color: isSelected ? KColors.whiteColor : KColors.blackColor,
                  ))),
    );
  }

  SizedBox scheduleDataWidget() {
    return SizedBox(
      height: KSize.screenHeight - KSize.getProportionateScreenHeight(270),
      child: Scrollbar(
        child: ListView.separated(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            separatorBuilder: (context, index) {
              return SizedBox(
                height: KSize.getProportionateScreenHeight(15),
              );
            },
            itemBuilder: (context, index) {
              return buildProvider(context, index);
            },
            itemCount: 5),
      ),
    );
  }

  Widget buildProvider(context, int id) {
    return GestureDetector(
      onTap: () async {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            providerDataAndMoneyWidget(context),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            dateAndTimeTextWidget(context),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            rowOfDateAndTimeWidget(context),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            rowOfCanceledAndRescheduleWidget(context),
          ],
        ),
      ),
    );
  }

  Row providerDataAndMoneyWidget(BuildContext context) {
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
          // backgroundImage:
          // provider.photo == null ? null : NetworkImage(provider.photo!)),
        ),
        SizedBox(width: KSize.screenWidth * .77 * .07),
        providerData(context),
        const Spacer(),
        turnWidget(context),
      ],
    );
  }

  Column providerData(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        providerName(context),
        SizedBox(height: KSize.getProportionateScreenHeight(5)),
        providerMajor(context),
      ],
    );
  }

  SizedBox providerName(BuildContext context) {
    return SizedBox(
      width: KSize.screenWidth * .77 * .4,
      child: Text(
        "ahmed khattab khattabkhattab",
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

  Row providerMajor(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "dentist",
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
          "0",
          // provider.averageRating == null
          //     ? "0"
          //     : provider.averageRating.toStringAsFixed(1),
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

  Container turnWidget(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: KColors.greenColor,
          )),
      child: SizedBox(
        width: "15".length > 2 ? KSize.screenWidth * .77 * .12 : null,
        child: Text(
          "150",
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

  Row rowOfDateAndTimeWidget(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        dateAndTimeWidget(context, "20 Dec 2022", true),
        SizedBox(
          width: KSize.getProportionateScreenWidth(20),
        ),
        dateAndTimeWidget(context, "12pm-5pm", false),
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

  Row rowOfCanceledAndRescheduleWidget(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 1,
          child: canceledOrRescheduleButtonWidget(context, true),
        ),
        Flexible(
            flex: 1, child: canceledOrRescheduleButtonWidget(context, false)),
      ],
    );
  }

  ElevatedButton canceledOrRescheduleButtonWidget(context, bool isCanceled) {
    return ElevatedButton(
      onPressed: () {},
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(
          isCanceled ? KColors.scheduleCancelColor : KColors.greenColor,
        ),
        padding: MaterialStateProperty.all<EdgeInsets>(
          EdgeInsets.symmetric(vertical: 13, horizontal: isCanceled ? 30 : 20),
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      ),
      child: Text(
        isCanceled ? KString.scheduleButtonCancel : KString.scheduleButtonReschedule,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 14
                  : KSize.getProportionateScreenWidth(14),
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }
}
