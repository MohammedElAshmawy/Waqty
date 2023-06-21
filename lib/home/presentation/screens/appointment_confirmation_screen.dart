import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/appointment_approved_screen.dart';
import 'package:wqty/home/presentation/screens/bottomNavigation_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class AppointmentConfirmation extends StatelessWidget {
  const AppointmentConfirmation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            // HomeCubit.get(context).getSlotsAndTime(HomeCubit.get(context).appointmentDate!);
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          "Confirmation",
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 20,
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 24.0),
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                  horizontal: KSize.getProportionateScreenWidth(32),
                  vertical: KSize.getProportionateScreenHeight(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(20),
                  ),
                  providerImageWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(5),
                  ),
                  providerNameWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(5),
                  ),
                  providerMajorWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  checkBoxBookForAnother(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  nameTextFieldForOther(),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  phoneTextFieldForOther(),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  genderDropdownButton(),
                  makeDividerWidget(),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  ageTextFieldForOther(),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(20),
                  ),
                  bookingDetailsWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  bookingDetailsTimeAndDateWidget(context, true),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  bookingDetailsTimeAndDateWidget(context, false),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(20),
                  ),
                  appointmentTypeWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  appointmentsWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  appointmentsAndPrice(
                      context,
                      true,
                      HomeCubit.get(context)
                          .appointmentPrice
                          .toStringAsFixed(0),
                      ""),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(70),
                  ),
                ],
              ),
            ),
            makeAppointmentButtonWidget(context),
          ],
        ),
      ),
    );
  }

  Container providerImageWidget(BuildContext context) {
    return Container(
      height: KSize.getProportionateScreenWidth(90),
      width: KSize.getProportionateScreenWidth(90),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.circle,
        image: HomeCubit.get(context).providerDetails.photo == null
            ? null
            : DecorationImage(
                image: NetworkImage(
                    HomeCubit.get(context).providerDetails.photo.toString()),
                fit: BoxFit.fitHeight,
              ),
      ),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.name,
      textAlign: TextAlign.center,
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
      HomeCubit.get(context).providerDetails.specialist!,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(16),
            color: KColors.writeReviewColor,
          ),
    );
  }

  Row checkBoxBookForAnother(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        BlocConsumer<HomeCubit, HomeState>(
          buildWhen: (previous, current) {
            return current is OnChangeBookForMeState;
          },
          listener: (context, state) {},
          builder: (context, state) {
            return Checkbox(
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: HomeCubit.get(context).bookForAnother,
              activeColor: KColors.greenColor,
              onChanged: (value) {
                HomeCubit.get(context).changeBookForAnother(value!);
              },
            );
          },
        ),
        Text(
          KString.confirmAppointmentAnotherOne,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? 14
                    : KSize.getProportionateScreenWidth(14),
                color: KColors.blackColor,
              ),
        ),
      ],
    );
  }

  BlocConsumer<HomeCubit, HomeState> nameTextFieldForOther() {
    return BlocConsumer<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnChangeBookForMeState;
        },
        listener: (context, state) {},
        builder: (context, state) {
          return HomeCubit.get(context).bookForAnother
              ? TextFieldWidget(
                  formKey: HomeCubit.get(context).nameGlobalKey,
                  controller:
                      HomeCubit.get(context).nameConfirmTextEditingController,
                  enumTextField: EnumTextField.name,
                  isCircularBoarder: false,
                )
              : Container();
        });
  }

  BlocConsumer<HomeCubit, HomeState> phoneTextFieldForOther() {
    return BlocConsumer<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnChangeBookForMeState;
        },
        listener: (context, state) {},
        builder: (context, state) {
          return HomeCubit.get(context).bookForAnother
              ? TextFieldWidget(
                  formKey: HomeCubit.get(context).phoneGlobalKey,
                  controller:
                      HomeCubit.get(context).phoneConfirmTextEditingController,
                  enumTextField: EnumTextField.phone,
                  isCircularBoarder: false,
                )
              : Container();
        });
  }

  BlocConsumer<HomeCubit, HomeState> genderDropdownButton() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is OnChangeBookForMeState ||
            current is OnChangeGenderState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return HomeCubit.get(context).bookForAnother
            ? DropdownButton<String>(
                dropdownColor: KColors.backgroundColor,
                isExpanded: true,
                hint: Text(
                  KString.confirmAppointmentGender,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: (KSize.screenWidth > 400 &&
                                KSize.screenHeight > 550)
                            ? 15
                            : KSize.screenWidth > 400
                                ? KSize.getProportionateScreenHeight(15)
                                : KSize.screenHeight > 400
                                    ? KSize.getProportionateScreenWidth(15)
                                    : ((KSize.screenWidth +
                                                KSize.screenHeight) /
                                            2) *
                                        .02,
                        color: KColors.greyColorWithNotOpacityThink,
                      ),
                ),
                value: HomeCubit.get(context).gender,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down),
                items: HomeCubit.get(context).genders.map((gender) {
                  return DropdownMenuItem(
                    value: gender,
                    child: Text(
                      gender,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .copyWith(
                            fontSize: (KSize.screenWidth > 400 &&
                                    KSize.screenHeight > 550)
                                ? 15
                                : KSize.screenWidth > 400
                                    ? KSize.getProportionateScreenHeight(15)
                                    : KSize.screenHeight > 400
                                        ? KSize.getProportionateScreenWidth(15)
                                        : ((KSize.screenWidth +
                                                    KSize.screenHeight) /
                                                2) *
                                            .02,
                            color: KColors.greyColorWithNotOpacityThink,
                          ),
                    ),
                  );
                }).toList(),
                onChanged: (String? value) {
                  HomeCubit.get(context).choseGender(value!);
                })
            : Container();
      },
    );
  }

  BlocConsumer<HomeCubit, HomeState> ageTextFieldForOther() {
    return BlocConsumer<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnChangeBookForMeState;
        },
        listener: (context, state) {},
        builder: (context, state) {
          return HomeCubit.get(context).bookForAnother
              ? TextFieldWidget(
                  formKey: HomeCubit.get(context).ageGlobalKey,
                  controller:
                      HomeCubit.get(context).ageConfirmTextEditingController,
                  enumTextField: EnumTextField.age,
                  isCircularBoarder: false,
                )
              : Container();
        });
  }

  BlocConsumer<HomeCubit, HomeState> makeDividerWidget() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is OnChangeBookForMeState;
      },
      listener: (context, state) {},
      builder: (context, state) {
        return HomeCubit.get(context).bookForAnother
            ? Divider(
                color: Colors.grey.withOpacity(.4),
              )
            : Container();
      },
    );
  }

  Text bookingDetailsWidget(BuildContext context) {
    return Text(
      KString.confirmAppointmentBookingDetails,
      textAlign: TextAlign.start,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(16),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Row bookingDetailsTimeAndDateWidget(BuildContext context, bool isDate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          isDate
              ? Icons.calendar_month_rounded
              : Icons.access_time_filled_outlined,
          size: 20,
          color: KColors.greyColorWithNotOpacityThink,
        ),
        SizedBox(
          width: KSize.getProportionateScreenWidth(10),
        ),
        Text(
          isDate
              ? HomeCubit.get(context).appointmentDate!
              : "${HomeCubit.get(context).timeChosenName}-${HomeCubit.get(context).chooseToTime}",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: KColors.greyColorWithNotOpacityThink,
                fontSize: KSize.screenWidth > 400
                    ? 10
                    : KSize.getProportionateScreenWidth(10),
              ),
        ),
      ],
    );
  }

  Text appointmentTypeWidget(BuildContext context) {
    return Text(
      KString.confirmAppointmentTypes,
      textAlign: TextAlign.start,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 16
                : KSize.getProportionateScreenWidth(16),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Column appointmentsWidget(BuildContext context) {
    return Column(
      children: HomeCubit.get(context).appointmentData.map((e) {
        return Padding(
          padding: EdgeInsets.symmetric(
              vertical: KSize.getProportionateScreenHeight(5)),
          child: appointmentsAndPrice(context, false,
              double.parse(e.price).toStringAsFixed(0), e.title.toString()),
        );
      }).toList(),
    );
  }

  Row appointmentsAndPrice(
      BuildContext context, bool isAllPrice, String price, String name) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isAllPrice ? KString.confirmAppointmentPrice : "\t\t\t $name",
          textAlign: TextAlign.start,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? isAllPrice
                        ? 16
                        : 10
                    : KSize.getProportionateScreenWidth(isAllPrice ? 16 : 10),
                color: isAllPrice
                    ? KColors.blackColorWithNotOpacity
                    : KColors.appointmentConfirmationColor,
              ),
        ),
        FittedBox(
          child: SizedBox(
            width: KSize.screenWidth > 250
                ? null
                : KSize.getProportionateScreenWidth(isAllPrice ? 40 : 60),
            child: Text(
              isAllPrice
                  ? "$price ${KString.confirmAppointmentPriceEGP}"
                  : "$price ${KString.confirmAppointmentPriceEGP}\t\t\t",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontSize: KSize.screenWidth > 400
                        ? isAllPrice
                            ? 16
                            : 10
                        : KSize.getProportionateScreenWidth(
                            isAllPrice ? 16 : 10),
                    color: isAllPrice
                        ? KColors.blackColor
                        : KColors.appointmentConfirmationColor,
                  ),
            ),
          ),
        ),
      ],
    );
  }

  Align makeAppointmentButtonWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: KSize.getProportionateScreenWidth(24)),
        child: BlocConsumer<HomeCubit, HomeState>(
          buildWhen: (previous, current) {
            return current is OnAddAppointmentLoadingState ||
                current is OnAddAppointmentErrorState ||
                current is OnAddAppointmentSuccessState;
          },
          listener: (context, state) {

            if (state is OnAddAppointmentSuccessState) {
              // Navigator.
              // Navigator.push(context, MaterialPageRoute(
              //             builder: (context) =>  AppointmentApprovedScreen( appointmentId: state.appointmentId,)),);
              // Navigator.of(context).popUntil((route) => route.isFirst);
              
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>  AppointmentApprovedScreen( appointmentId: state.appointmentId,)),
                      (route) => route.isFirst);
            }else if(state is OnAddAppointmentErrorState){
              KConstant.toast("time is token");
            }
            else {
              print("that is an error");
            }
          },
          builder: (context, state) {
            return ButtonHome(
              state: state is OnAddAppointmentLoadingState
                  ? "OnLoadingState"
                  : "notOnLoadingState",
              child: const Text(KString.makeAppointmentButtonText),
              onPressed: () {
                if (HomeCubit.get(context).bookForAnother &&
                    (!HomeCubit.get(context)
                            .nameGlobalKey
                            .currentState!
                            .validate() ||
                        !HomeCubit.get(context)
                            .phoneGlobalKey
                            .currentState!
                            .validate() ||
                        !HomeCubit.get(context)
                            .ageGlobalKey
                            .currentState!
                            .validate() ||
                        HomeCubit.get(context).gender == null)) {
                  if (HomeCubit.get(context).gender == null &&
                      (HomeCubit.get(context)
                              .nameGlobalKey
                              .currentState!
                              .validate() &&
                          HomeCubit.get(context)
                              .phoneGlobalKey
                              .currentState!
                              .validate() &&
                          HomeCubit.get(context)
                              .ageGlobalKey
                              .currentState!
                              .validate())) {
                    KConstant.toast(KString.confirmAppointmentChooseGender);
                  }
                  return;
                } else if (HomeCubit.get(context).bookForAnother &&
                    (HomeCubit.get(context)
                            .nameGlobalKey
                            .currentState!
                            .validate() ||
                        HomeCubit.get(context)
                            .phoneGlobalKey
                            .currentState!
                            .validate() ||
                        HomeCubit.get(context)
                            .ageGlobalKey
                            .currentState!
                            .validate() ||
                        HomeCubit.get(context).gender != null)) {
                  FocusScope.of(context).unfocus();
                  HomeCubit.get(context).nameGlobalKey.currentState!.save;
                  HomeCubit.get(context).phoneGlobalKey.currentState!.save;
                  HomeCubit.get(context).ageGlobalKey.currentState!.save;
                  HomeCubit.get(context).confirmAppointment();
                } else if (!HomeCubit.get(context).bookForAnother) {
                  HomeCubit.get(context).confirmAppointment();
                }
              },
            );
          },
        ),
      ),
    );
  }
}
