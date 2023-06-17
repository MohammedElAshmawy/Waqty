import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';

class ScheduleDetailsScreen extends StatelessWidget {
  const ScheduleDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: CustomScrollView(
          slivers: [
        SliverAppBar(
          backgroundColor: KColors.whiteColor,
          elevation: 0,
          pinned: true,
          leading: IconButton(
            icon: Icon(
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
            background: Image.asset(
              "assets/images/doctor.png",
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
      ]),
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
        rowOfDataWidget(context, "Date", "15 Sep 2023"),
        dividerWidget(),
        rowOfDataWidget(context, "Slots", "Afternoon"),
        dividerWidget(),
        rowOfDataWidget(context, "Time", "12.30 PM"),
        dividerWidget(),
        rowOfDataWidget(context, "Your turn", "15"),
        dividerWidget(),
        rowOfDataWidget(context, "Current appointment", "3"),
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
      "Dr. Peter",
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
      "Physiatrist",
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
        "Your approximate waiting time is",
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 16
                  : KSize.getProportionateScreenWidth(16),
              color: KColors.greyColorWithNotOpacityThink,
            ),
      );

  Text waitingTimeWidget(BuildContext context) => Text(
      "05hr. 30min. 20sec",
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
