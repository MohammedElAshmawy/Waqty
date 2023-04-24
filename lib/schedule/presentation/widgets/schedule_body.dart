import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/schedule/presentation/screens/schedule_details_screen.dart';

class ScheduleBody extends StatelessWidget {
  const ScheduleBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            slotsContainers(),
           const SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 500,
              child: ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  separatorBuilder: (context, index) {
                    return const SizedBox(
                      height: 15,
                    );
                  },
                  itemBuilder: (context, index) {
                    ///
                    return buildProvider(context, index);
                  },
                  itemCount: 5),
            ),
          ],
        ),
      ),
    );
  }
  Widget slotsContainers() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        slotsContainer("Upcoming", false),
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
  Widget buildProvider(context, int id) {
    return GestureDetector(
      onTap: () async {
        KConstant.navigateToNextScreen(context, ScheduleDetailsScreen());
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.greenAccent,
                    radius: 25,
                  ),
                  const SizedBox(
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
                     const SizedBox(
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
                         const SizedBox(width: 20,),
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
                    child:const Text("35"),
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
                        const SizedBox(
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
                        const SizedBox(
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
                    child:const Text("Cancel"),
                  ),
                  Container(
                    height: 45,
                    width: 130,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: KColors.greenColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:const Text("Reschedule"),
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
