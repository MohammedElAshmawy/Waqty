import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/appointment_confirmation_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class MakeAppointmentScreen extends StatelessWidget {
  const MakeAppointmentScreen({Key? key}) : super(key: key);

//وانت بتضغط علي الزرار وتديله تاريه الان
  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData = MediaQuery.of(context);
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SizedBox(
        height: queryData.size.height -
             AppBar().preferredSize.height -
            queryData.padding.top,
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: KSize.getProportionateScreenWidth(24)),
          child: SizedBox(
            height: queryData.size.height > 500
          ? queryData.size.height -
               AppBar().preferredSize.height -
              queryData.padding.top
                : queryData.size.height > 350
        ? KSize.getProportionateScreenHeight(850)
              : KSize.getProportionateScreenHeight(900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text(
                      "Schedule",
                      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                        fontSize:  KSize.screenWidth > 400
                            ? 20
                            : KSize.getProportionateScreenWidth(20),
                        color: KColors.blackColorWithNotOpacity,
                      ),
                      // TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
                    ),
                    BlocConsumer<HomeCubit, HomeState>(
                      listener: (context, state) {},
                      builder: (context, state) {
                        return Text(
                          KConstant.monthName(int.parse(HomeCubit.get(context).monthValue)),
                          // HomeCubit.get(context).monthValue,
                          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                            fontSize:  KSize.screenWidth > 400
                                ? 16
                                : KSize.getProportionateScreenWidth(16),
                            color: KColors.greenColor,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                buildDatePicker(context),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                 Text(
                  KString.appointmentSlotsText,
                  style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontSize:  KSize.screenWidth > 400
                      ? 20
                      : KSize.getProportionateScreenWidth(20),
                  color: KColors.blackColorWithNotOpacity,
                  ),
                 ),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                slotsContainers(context),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                 Text(
                  KString.appointmentTimeText,
                  style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontSize:  KSize.screenWidth > 400
                        ? 20
                        : KSize.getProportionateScreenWidth(20),
                    color: KColors.blackColorWithNotOpacity,
                  ),
                 ),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                 SizedBox(height: 40, child: timeContainers()),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                 Text(
                  KString.appointmentTypeText,
                  style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontSize:  KSize.screenWidth > 400
                        ? 20
                        : KSize.getProportionateScreenWidth(20),
                    color: KColors.blackColorWithNotOpacity,
                  ),
                 ),
                SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
                ///
                appointmentTypeContainers(context),
                const Spacer(),
                ButtonHome(
                  state: "",
                  child:const Text(KString.makeAppointmentButtonText),
                  ///
                  onPressed: () {
                    // if(HomeCubit.get(context).appointmentDate ==null || HomeCubit.get(context).timeChosenName ==null ||
                    //     HomeCubit.get(context).appointmentType=="" ||HomeCubit.get(context).appointmentIndexValue ==null){
                    //   print(HomeCubit.get(context).appointmentIndexValue);
                    // }else{
                      KConstant.navigateToNextScreen(context, AppointmentConfirmation());
                    //   print(HomeCubit.get(context).appointmentIndexValue);
                    // }
                  },
                ),
                 SizedBox(
                  height: KSize.getProportionateScreenHeight(20),
                ),
              ],
            ),
          ),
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
          width: 70,
          initialSelectedDate: DateTime.now(),
          selectionColor: KColors.blackColorWithNotOpacity,
          dayTextStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 14,
            color: KColors.greyColorWithNotOpacityThink,
          ),
          dateTextStyle: Theme
              .of(context)
              .textTheme
              .headlineLarge!
              .copyWith(
            fontSize: 18,
            color: KColors.blackColorWithNotOpacity,
          ),
          onDateChange: (DateTime dateTime) {
            HomeCubit.get(context).onSelectedDay(dateTime);

            print("hello ${dateTime.year}-${dateTime.month}-${dateTime.day}");

            ///
            HomeCubit.get(context).getSlotsAndTime("${dateTime.year}-${dateTime.month}-${dateTime.day}");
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
          return SizedBox(
            height: 40,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    print(HomeCubit.get(context).slotsData[index]);
                    HomeCubit.get(context).choseSlots(HomeCubit.get(context).slotsData[index]);
                  },
                  child: slotsContainer(context,HomeCubit.get(context).slotsData[index],
                      HomeCubit.get(context).slotsChosenName),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: KSize.getProportionateScreenWidth(20),
                );
              },
              itemCount: HomeCubit.get(context).slotsData.length,
            ),
          );
        }

      },
    );
  }

  Container slotsContainer(BuildContext context,String text, String? selectedName) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        color: text == selectedName
            ? KColors.blackColorWithNotOpacity
            : KColors.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
          child: Text(
        text,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: KSize.screenWidth>400?
              14:KSize.getProportionateScreenWidth(14),
          color: selectedName != null
        ? text == selectedName
        ? KColors.whiteColor
            : KColors.blackColor
            : KColors.blackColorWithNotOpacity.withOpacity(.5),
        ),

        ),
      ),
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
          itemBuilder: (context, index) => item[index].isBooked == 1
              ? slotsContainer(context,item[index].timeFrom,null)

              : InkWell(
                  onTap: () {

                    HomeCubit.get(context).choseTime(item[index].timeFrom);
                    HomeCubit.get(context).choseSlotId(item[index].slotId);

                  },
                  child: slotsContainer(context,item[index].timeFrom, HomeCubit.get(context).timeChosenName)
                ),
          separatorBuilder: (context, index) =>  SizedBox(
            width: KSize.getProportionateScreenWidth(20),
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
        return SizedBox(
          height: 40,
          child: HomeCubit.get(context).providerDetails.services==null ? Container():ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  if(HomeCubit.get(context).appointmentData.contains(HomeCubit.get(context).providerDetails.services![index].title)){

                    HomeCubit.get(context).deleteItemFromAppointmentData(HomeCubit.get(context).providerDetails.services![index].title);
                  }else{
                    HomeCubit.get(context).addItemToAppointmentData(HomeCubit.get(context).providerDetails.services![index].title);
                  }
                },
                child: appointmentTypeContainer(
                          context,
                          HomeCubit.get(context)
                              .providerDetails
                              .services![index]
                              .title,
                          HomeCubit.get(context).appointmentData.contains(
                              HomeCubit.get(context)
                                  .providerDetails
                                  .services![index]
                                  .title)),
                    );
            },
            separatorBuilder: (context, index) {
              return  SizedBox(
                width: KSize.getProportionateScreenWidth(20),
              );
            },
            itemCount: HomeCubit.get(context).providerDetails.services!.length,
          ),
        );
      },
    );
  }

  Container appointmentTypeContainer(BuildContext context ,String text, bool isFound) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 9),
        decoration: BoxDecoration(
          color:
              isFound ? KColors.blackColorWithNotOpacity : KColors.whiteColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(text,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: KSize.screenWidth > 400
                        ? 14
                        : KSize.getProportionateScreenWidth(14),
                    color: isFound ? KColors.whiteColor : KColors.blackColor,
                  )),
        ));
  }
}
