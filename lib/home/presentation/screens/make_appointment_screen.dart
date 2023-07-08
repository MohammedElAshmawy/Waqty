import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/domain/entities/providers_details/service.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/appointment_confirmation_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';
import 'package:wqty/home/presentation/widgets/empty_app_bar.dart';

class MakeAppointmentScreen extends StatelessWidget {
  final int? newAppointmentID;
  const MakeAppointmentScreen({this.newAppointmentID,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const EmptyAppBar(title: null,),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h,),
                  monthAndScheduleWidget(context),
                  SizedBox(height: 20.h,),
                  buildDatePicker(context),
                  SizedBox(height: 30.h,),
                  BlocConsumer<HomeCubit, HomeState>(
                    buildWhen: (previous, current){
                      if(current is OnGetProviderTimesLoadingState ||
                          current is OnGetProviderTimesErrorState ||
                          current is OnGetProviderTimesSuccessState ||
                          current is OnGetProviderTimesCatchErrorState
                      ){
                        return true;
                      }else{
                        return false;
                      }
                    } ,
                    listener: (context, state) {},
                    builder: (context, state) {
                      return HomeCubit.get(context).slotsData.isEmpty
                          ? Column(
                              children: [
                                Center(
                                    child: SizedBox(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                .3,
                                        child:
                                            Image.asset(KString.noTimesImage))),
                                SizedBox(height: 20.h),
                                Center(
                                  child: RichText(
                                    text: TextSpan(
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineLarge!
                                          .copyWith(
                                            fontSize: 12.sp,
                                            height: 1.2.h,
                                            color: KColors
                                                .blackColorWithNotOpacity,
                                          ),
                                      children: [
                                        textSpanWidget(
                                            KString.searchNotFoundText1,
                                            KColors.errorColor),
                                        textSpanWidget(
                                            KString.noTimesFoundText1, null),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                slotsTextWidget(context),
                                SizedBox(
                                  height: 20.h,
                                ),
                                slotsContainers(context),
                                SizedBox(
                                  height: 30.h,
                                ),
                                timeTextWidget(context),
                                SizedBox(
                                  height: 30.h,
                                ),
                                timeContainers(),
                                SizedBox(
                                  height: 25.h,
                                ),
                                appointmentTextWidget(context),
                                SizedBox(
                                  height: 25.h,
                                ),
                                appointmentTypeContainers(context),
                              ],
                            );
                    },
                  ),
                  SizedBox(
                    height: 200.h,
                  ),
                ],
              ),
            ),
            confirmButtonWidget(context),
          ],
        ),



      ),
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
  Row monthAndScheduleWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          KString.appointmentScheduleText,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 20.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
        ),
        BlocConsumer<HomeCubit, HomeState>(
          buildWhen: (previous, current) {
            return current is OnSelectedDayState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return Text(
              KConstant.monthName(int.parse(HomeCubit.get(context).monthValue)),
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 16.sp,
                color: KColors.greenColor,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget buildDatePicker(context) {
    return DatePicker(
      DateTime.now(),
      height: 100.h,
      width: 62.w,
      initialSelectedDate: DateTime.now(),
      selectionColor: KColors.blackColorWithNotOpacity,
      dayTextStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 14.sp,
        color: KColors.greyColorWithNotOpacityThink,
      ),
      dateTextStyle: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 18.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
      onDateChange: (DateTime dateTime) {
        if(MyConnectivity.isOnline()){
          HomeCubit.get(context).changeMonthOnSelectedDay(dateTime);
          HomeCubit.get(context).getSlotsAndTime(
              "${dateTime.year}-${dateTime.month}-${dateTime.day}");
        }else{
          KConstant.toast(KString.errorToast);
        }
      },
    );
  }

  Text slotsTextWidget(BuildContext context) {
    return Text(
      KString.appointmentSlotsText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize:20.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  Widget slotsContainers(context) {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is OnGetProviderTimesSuccessState ||
            current is OnChangeSlotsNameState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        if (state is OnGetProviderTimesLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorWithNotOpacity,
            ),
          );
        } else {
          return SizedBox(
            height: 40.h,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    HomeCubit.get(context)
                        .choseSlots(HomeCubit.get(context).slotsData[index]);
                  },
                  child: slotsContainer(
                      context,
                      HomeCubit.get(context).slotsData[index],
                      HomeCubit.get(context).slotsChosenName),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 10.w,
                );
              },
              itemCount: HomeCubit.get(context).slotsData.length,
            ),
          );
        }
      },
    );
  }

  Widget timeContainers() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnChangeTimeNameState ||
            current is OnChangeSlotsNameState ||
            current is OnGetProviderTimesSuccessState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        List<Time> item = HomeCubit.get(context).slotsChosenName ==
            KString.appointmentMorningText
            ? HomeCubit.get(context).timeMorningData
            : HomeCubit.get(context).slotsChosenName ==
            KString.appointmentAfternoonText
            ? HomeCubit.get(context).timeAfternoonData
            : HomeCubit.get(context).timeEveningData;
        return SizedBox(
          height: 40.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => item[index].isBooked == 1
                ? slotsContainer(context, item[index].timeFrom, null)
                : InkWell(
                onTap: () {
                  HomeCubit.get(context).choseTime(item[index].timeFrom,item[index].timeTo);
                  HomeCubit.get(context).choseSlotId(item[index].slotId);
                },
                child: slotsContainer(context, item[index].timeFrom,
                    HomeCubit.get(context).timeChosenName)),
            separatorBuilder: (context, index) => SizedBox(
              width: 10.w,
            ),
            itemCount: item.length,
          ),
        );
      },
    );
  }

  Container slotsContainer(BuildContext context, String text, String? selectedName) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: text == selectedName
            ? KColors.blackColorWithNotOpacity
            : KColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 14.sp,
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

  Text timeTextWidget(BuildContext context) {
    return Text(
      KString.appointmentTimeText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 20.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  Text appointmentTextWidget(BuildContext context) {
    return Text(
      KString.appointmentTypeText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 20.sp,
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }


  Widget appointmentTypeContainers(context) {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnChangeTimeNameState ||
            current is OnChangeSlotsNameState ||
            current is OnGetProviderTimesSuccessState ||
            current is OnChangeAppointmentState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return SizedBox(
          height: 40.h,
          child: HomeCubit.get(context).providerDetails.services == null
              ? Container()
              : ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        if (HomeCubit.get(context).appointmentData.contains(
                            HomeCubit.get(context).providerDetails.services![index])) {
                          HomeCubit.get(context).deleteItemFromAppointmentData(
                              HomeCubit.get(context)
                                  .providerDetails
                                  .services![index]);
                        }
                        else {
                          if(HomeCubit.get(context).providerDetails.services![index].title.toUpperCase() =="EXAMINE"){
                              bool isAdded=true;
                            for(ProviderService providerService in HomeCubit.get(context).appointmentData){
                              if(providerService.title.toUpperCase() =="REEXAMINE"){
                                isAdded=false;
                                break;
                              }
                            }
                            if (isAdded) {
                              HomeCubit.get(context).addItemToAppointmentData(
                                  HomeCubit
                                      .get(context)
                                      .providerDetails
                                      .services![index]);
                            }
                          }
                          else if(HomeCubit.get(context).providerDetails.services![index].title.toUpperCase() =="REEXAMINE"){

                            bool isAdded=true;
                            for(ProviderService providerService in HomeCubit.get(context).appointmentData){
                              if(providerService.title.toUpperCase() =="EXAMINE"){
                                isAdded=false;
                                break;
                              }
                            }
                            if (isAdded) {
                              HomeCubit.get(context).addItemToAppointmentData(
                                  HomeCubit
                                      .get(context)
                                      .providerDetails
                                      .services![index]);
                            }
                          }
                          else{
                            HomeCubit.get(context).addItemToAppointmentData(
                                HomeCubit
                                    .get(context)
                                    .providerDetails
                                    .services![index]);
                          }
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
                                  .services![index]),


                          (HomeCubit.get(context).providerDetails.services![index].title.toUpperCase()=="REEXAMINE"
                              && HomeCubit.get(context).checkIsShadedOrNot("EXAMINE")) ||
                              (HomeCubit.get(context).providerDetails.services![index].title.toUpperCase()=="EXAMINE"
                                  && HomeCubit.get(context).checkIsShadedOrNot("REEXAMINE"))
                              ? true
                              : false
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      width: 20.w,
                    );
                  },
                  itemCount:
                      HomeCubit.get(context).providerDetails.services!.length,
                ),
        );
      },
    );
  }

  Container appointmentTypeContainer
      (BuildContext context, String text, bool isFound ,bool isShaded) {
    return Container(
        padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        decoration: BoxDecoration(
          color:
          isFound ? KColors.blackColorWithNotOpacity : KColors.whiteColor,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text(
              text,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 14.sp,
                    color:isShaded?
                        KColors.blackColorWithNotOpacity.withOpacity(.5):isFound?
                KColors.whiteColor : KColors.blackColor,
              )),
        ));
  }

  Align confirmButtonWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 30.h),
        child: BlocConsumer<HomeCubit, HomeState>(
          buildWhen: (previous, current){
            if(current is OnGetProviderTimesLoadingState ||
                current is OnGetProviderTimesErrorState ||
                current is OnGetProviderTimesSuccessState ||
                current is OnGetProviderTimesCatchErrorState
            ){
              return true;
            }else{
              return false;
            }
          } ,
          listener: (context, state) {},
          builder: (context, state) {
            return ButtonHome(
              state: HomeCubit.get(context).slotsData.isEmpty
                  ? "OnLoadingState"
                  : "notOnLoadingState",
              child: const Text(KString.makeAppointmentButtonText),
              onPressed: () {
                if( HomeCubit.get(context).slotsData.isNotEmpty){
                  if (HomeCubit.get(context).appointmentDate == null ||
                      HomeCubit.get(context).timeChosenName == "" ||
                      HomeCubit.get(context).slotsChosenName == "" ||
                      HomeCubit.get(context).appointmentData.isEmpty) {
                    KConstant.toast("fill all fields");
                  } else {
                    HomeCubit.get(context).clearAnotherPersonData();
                    KConstant.navigateToNextScreen(
                        context,
                        AppointmentConfirmation(
                          newAppointmentID: newAppointmentID,
                        ));
                  }
                }
              },
            );
          },
        ),
      ),
    );
  }

}
