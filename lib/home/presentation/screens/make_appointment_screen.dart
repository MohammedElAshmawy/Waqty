import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class MakeAppointmentScreen extends StatelessWidget {
  const MakeAppointmentScreen({Key? key}) : super(key: key);

//وانت بتضغط علي الزرار وتديله تاريه الان
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Schedule",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
                ),
                BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    return Text(
                      KConstant.monthName(
                          int.parse(HomeCubit
                              .get(context)
                              .monthValue)),
                      // HomeCubit.get(context).monthValue,
                      style: Theme
                          .of(context)
                          .textTheme
                          .subtitle1!
                          .copyWith(
                        fontSize: 20,
                        color: KColors.greenColor,
                      ),
                    );
                  },
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            buildDatePicker(context),
            SizedBox(
              height: 20,
            ),
            Text(
              KString.appointmentSlotsText,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
            ),
            SizedBox(
              height: 20,
            ),
            slotsContainers(context),
            SizedBox(
              height: 20,
            ),
            Text(
              KString.appointmentTimeText,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
            ),
            SizedBox(
              height: 20,
            ),
            Container(height: 40, child: timeContainers()),
            SizedBox(
              height: 20,
            ),
            Text(
              KString.appointmentTypeText,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
            ),
            SizedBox(
              height: 20,
            ),
            appointmentTypeContainers(context),
            Spacer(),
            ///
            ButtonHome(
              state: "",
              child: Text(KString.makeAppointmentButtonText),
              onPressed: () {
                print(111);
                ///
                ///
                ///
                ///
              },
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> buildDatePicker(context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        return DatePicker(
          DateTime.now(),
          height: 90,
          initialSelectedDate: DateTime.now(),
          selectionColor: KColors.blackColorWithNotOpacity,
          dateTextStyle: Theme
              .of(context)
              .textTheme
              .subtitle1!
              .copyWith(
            fontSize: 18,
            color: KColors.blackColor,
          ),
          onDateChange: (DateTime dateTime) {
            HomeCubit.get(context).onSelectedDay(dateTime);

            print("hello ${dateTime.year}-${dateTime.month}-${dateTime.day}");

            ///
//${dateTime.year}-${dateTime.month}-${dateTime.day}

            HomeCubit.get(context).getSlotsAndTime("${dateTime.year}-${dateTime.month}-${dateTime.day}");
            // HomeCubit.get(context).getSlotsAndTime("2023-3-29");

          },
        );
      },
    );
  }

  Widget slotsContainers(context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        if(state is OnGetProviderTimesLoadingState){
          return Center(
            child: CircularProgressIndicator(
              color: KColors.blackColor,
            ),
          );
        }else{
          return Container(
            height: 40,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    ///
                    print(HomeCubit.get(context).slotsData[index]);
                    HomeCubit.get(context).choseSlots(HomeCubit.get(context).slotsData[index]);
                  },
                  child: slotsContainer(HomeCubit.get(context).slotsData[index],
                      HomeCubit.get(context).slotsChosenName),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 20,
                );
              },
              itemCount: HomeCubit.get(context).slotsData.length,
            ),
          );
        }

      },
    );
  }

  Container slotsContainer(String text, String selectedName) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        color: text == selectedName ? KColors.blackColorWithNotOpacity : KColors
            .whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: text == selectedName
                  ? KColors.whiteColor
                  : KColors.blackColor,
            ),
          )),
    );
  }

  Widget timeContainers() {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        List<Time> item = HomeCubit.get(context).slotsChosenName ==
                KString.appointmentMorningText
            ? HomeCubit.get(context).timeMorningData
            : HomeCubit.get(context).slotsChosenName ==
                    KString.appointmentAfternoonText
                ? HomeCubit.get(context).timeAfternoonData
                : HomeCubit.get(context).timeEveningData;
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          ///
          itemBuilder: (context, index) => item[index].isBooked==1
              ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  decoration: BoxDecoration(
                    color: KColors.whiteColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                      child: Text(
                    item[index].timeFrom,
                    style: TextStyle(
                      color: KColors.blackColorWithNotOpacity.withOpacity(.5),
                    ),
                  )),
                )
              : InkWell(
                  onTap: () {
                    HomeCubit.get(context).choseTime(item[index].timeFrom);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    decoration: BoxDecoration(
                      color: HomeCubit.get(context).timeChosenName ==
                              item[index].timeFrom
                          ? KColors.blackColorWithNotOpacity
                          : KColors.whiteColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                        child: Text(
                      item[index].timeFrom,
                      style: TextStyle(
                        color: HomeCubit.get(context).timeChosenName ==
                                item[index].timeFrom
                            ? KColors.whiteColor
                            : KColors.blackColor,
                      ),
                    )),
                  ),
                ),
          separatorBuilder: (context, index) => SizedBox(
            width: 20,
          ),
          itemCount: item.length,
        );
      },
);
  }

  Widget appointmentTypeContainers(context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          height: 40,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return InkWell(
            onTap: () {
              HomeCubit.get(context).choseType(HomeCubit.get(context).appointmentData[index]);

            },
            child: appointmentTypeContainer( HomeCubit.get(context).appointmentData[index], HomeCubit.get(context).appointmentType),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(
            width: 20,
          );
        },
        itemCount: HomeCubit.get(context).appointmentData.length,
      ),
    );
  },
);

  }

  Container appointmentTypeContainer(String text, String selectedName) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 9),
      decoration: BoxDecoration(
        color:
        text==selectedName ? KColors.blackColorWithNotOpacity : KColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: text==selectedName ? KColors.whiteColor : KColors.blackColor,
            ),
          )),
    );
  }
}
