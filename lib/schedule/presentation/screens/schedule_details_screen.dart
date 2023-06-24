import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/schedule/presentation/controller/cuibit/schedule_cubit.dart';
import 'package:wqty/schedule/presentation/controller/state/schedule_state.dart';

class ScheduleDetailsScreen extends StatelessWidget {
  const ScheduleDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: BlocConsumer<ScheduleCubit, ScheduleState>(
        buildWhen:(previous, current){
          return current is OnGetScheduleDetailsLoadingState ||
              current is OnGetScheduleDetailsErrorState ||
              current is OnGetScheduleDetailsSuccessState;
        } ,
        listener: (context, state) {},
        builder: (context, state) {
          return state is OnGetScheduleDetailsLoadingState?
          Center(
              child: CircularProgressIndicator(
                color: KColors.blackColor,
              ))
          :
          CustomScrollView(
              slivers: [
            SliverAppBar(
              backgroundColor: KColors.whiteColor,
              elevation: 0,
              pinned: true,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.black,
                  size: 24,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              expandedHeight: 340,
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
        },
      ),
    );
  }

  Padding scheduleDetailsWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: KSize.getProportionateScreenWidth(24)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        SizedBox(height: KSize.getProportionateScreenHeight(20)),
        providerNameWidget(context),
        SizedBox(height: KSize.getProportionateScreenHeight(10)),
        providerMajorWidget(context),
        SizedBox(height: KSize.getProportionateScreenHeight(30)),
        rowOfDataWidget(context, KString.scheduleDetailsDate, ScheduleCubit.get(context).scheduleDetails.appointment.date),
        dividerWidget(),
        rowOfDataWidget(
            context,
            KString.scheduleDetailsSlots,
            KConstant.getTimeOfDay(int.parse(ScheduleCubit.get(context)
                .scheduleDetails
                .appointment
                .time
                .split(":")[0]))),
        dividerWidget(),
        rowOfDataWidget(context, KString.scheduleDetailsTime, ScheduleCubit.get(context).scheduleDetails.appointment.time),
        dividerWidget(),
        rowOfDataWidget(context, KString.scheduleDetailsTurn, ScheduleCubit.get(context).scheduleDetails.appointment.rank.toString()),
        dividerWidget(),
        rowOfDataWidget(context, KString.scheduleDetailsCurrentAppointment, ScheduleCubit.get(context).scheduleDetails.appointment.current.toString()),
        dividerWidget(),
        SizedBox(height: KSize.getProportionateScreenHeight(30)),
        waitingTimeTextWidget(context),
        SizedBox(height: KSize.getProportionateScreenHeight(10)),
        waitingTimeWidget(context),
        SizedBox(height: KSize.getProportionateScreenHeight(10)),
        callingProviderButtonWidget(),
        SizedBox(height: KSize.getProportionateScreenHeight(20)),
      ]),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      ScheduleCubit.get(context).scheduleDetails.provider.name,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 20
                : KSize.getProportionateScreenWidth(20),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
        ScheduleCubit.get(context).scheduleDetails.provider.specialist,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(16),
            color: KColors.greyColorWithNotOpacityThink,
          ),
    );
  }

  Row rowOfDataWidget(BuildContext context,String title,String data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 2,
          child: Text(
              title,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: KSize.screenWidth > 400
                      ? 18
                      : KSize.getProportionateScreenWidth(18),
                  color: KColors.blackColorWithNotOpacity,
            ),
          ),
        ),
        Flexible(
          child: Text(
            data,
            textAlign: TextAlign.end,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 16
                  : KSize.getProportionateScreenWidth(16),
              color: KColors.greyColorWithNotOpacityThink,
            ),
          ),
        ),
      ],
    );
  }

  Divider dividerWidget() {
    return Divider(
      color: Colors.grey.withOpacity(.4),
    );
  }

  Text waitingTimeTextWidget(BuildContext context) => Text(
        KString.scheduleDetailsWaitingTime,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 16
                  : KSize.getProportionateScreenWidth(16),
              color: KColors.greyColorWithNotOpacityThink,
            ),
      );

  Text waitingTimeWidget(BuildContext context,) => Text(
     KConstant.convertSecondsToTime(ScheduleCubit.get(context).scheduleDetails.appointment.waitingTime!),
    style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 20
                  : KSize.getProportionateScreenWidth(20),
              color: KColors.blackColorWithNotOpacity,
    ),
  );

  FloatingActionButton callingProviderButtonWidget() {
    return FloatingActionButton(
      backgroundColor: KColors.whiteColor,
      elevation: 10,
      shape: const CircleBorder(),
      child: const Icon(Icons.call),
      onPressed: () {},
    );
  }

}
