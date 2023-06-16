import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          KString.appointmentScheduleText,
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
          color: KColors.blackColorWithNotOpacity,
        ),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              slotsContainers(),
              SizedBox(
                height: KSize.getProportionateScreenHeight(20),
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: 15,
                    );
                  },
                  itemBuilder: (context, index) {
                    ///
                    return buildPopular(context, index);
                  },
                  itemCount: 2),
            ],
          ),
        ),
      ),
    );
  }
  Widget slotsContainers() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        slotsContainer("Upcomin", false),
        slotsContainer("Completed", true),
        slotsContainer("Canceled", false),
      ],
    );
  }


  Container slotsContainer(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        color:
        isSelected ? KColors.blackColorWithNotOpacity : KColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected
                  ? KColors.whiteColor
                  : KColors.blackColor,
            ),
          )),
    );
  }
  Widget buildPopular(context, int id) {
    return GestureDetector(
      onTap: () async {
        print(id);
      },
      child: Container(
        height: 230,
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.greenAccent,
                    radius: 25,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Dr.Peter",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          fontSize: 18,
                          color: KColors.blackColorWithNotOpacity,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Physiatrist",
                            style: Theme.of(context)
                                .textTheme
                                .headline1!
                                .copyWith(
                                fontSize: 14,
                                color:
                                KColors.greyColorWithNotOpacityThink),
                          ),
                          SizedBox(width: 20,),
                          Text(
                            " 4.0",
                            style: Theme.of(context).textTheme.subtitle2!.copyWith(
                              fontSize: 12,
                              color: KColors.greenColor,
                            ),
                          ),
                          Icon(
                            Icons.star,
                            color: KColors.greenColor,
                            size: 10,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: KColors.greenColor,
                      )
                    ),
                    child: Text("35"),
                  ),
                ],
              ),
              Text(
                KString.providersDateAndTimeText,
                style: Theme.of(context).textTheme.subtitle2!.copyWith(
                  color: KColors.blackColorWithNotOpacity,
                  fontSize: 16,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 45,
                    width: 130,
                    decoration: BoxDecoration(
                      color: KColors.popularTimeColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_month_rounded,
                          size: 20,
                          color: KColors.greyColorWithNotOpacityThink,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "20 Dec 2022",
                          style:
                          Theme.of(context).textTheme.headline1!.copyWith(
                            color: KColors.greyColorWithNotOpacityThink,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(width: 10,),
                  Container(
                    height: 45,
                    width: 130,
                    decoration: BoxDecoration(
                      color: KColors.popularTimeColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.access_time_filled_outlined,
                          size: 20,
                          color: KColors.greyColorWithNotOpacityThink,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "12pm-5pm",
                          style:
                          Theme.of(context).textTheme.headline1!.copyWith(
                            color: KColors.greyColorWithNotOpacityThink,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 45,
                    width: 130,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: KColors.scheduleCancelColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:Text("Cancel"),
                  ),
                  Container(
                    height: 45,
                    width: 130,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: KColors.greenColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text("Reschedule"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
