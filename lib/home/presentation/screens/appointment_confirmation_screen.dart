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
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          "Confirmation",
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 20,
                color: KColors.blackColorWithNotOpacity,
              ),
          // style: TextStyle(color: Colors.black),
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

                  BlocConsumer<HomeCubit, HomeState>(
                    buildWhen: (previous, current){
                      return current is OnChangeBookForMeState ;
                    },
                    listener: (context, state) {},
                    builder: (context, state) {
                      return HomeCubit.get(context).bookForAnother
                          ? Divider(
                              color: Colors.grey.withOpacity(.4),
                            )
                          : Container();
                    },
                  ),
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

                  bookingDetailsTimeAndDateWidget(context,true),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  bookingDetailsTimeAndDateWidget(context,false),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(20),
                  ),
                  appointmentTypeWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(10),
                  ),
                  appointmentsAndPrice(context,false),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(20),
                  ),
                  appointmentsAndPrice(context,true),
                   SizedBox(
                    height: KSize.getProportionateScreenHeight(50),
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

  Row appointmentsAndPrice(BuildContext context, bool isAllPrice) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isAllPrice ? "Appointment Price" : "\t\t\t Re-Examination",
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
              isAllPrice ?"150 EGP":"150 EGP\t\t\t",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontSize: KSize.screenWidth > 400
                        ? isAllPrice
                            ? 16
                            : 10
                        : KSize.getProportionateScreenWidth(isAllPrice ? 16 : 10),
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

  Row bookingDetailsTimeAndDateWidget(BuildContext context,bool isDate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          isDate?Icons.calendar_month_rounded:Icons.access_time_filled_outlined,
          size: 20,
          color: KColors.greyColorWithNotOpacityThink,
        ),
         SizedBox(
          width: KSize.getProportionateScreenWidth(10),
        ),
        Text(
         isDate? "20 Dec 2022":"12pm-5pm",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: KColors.greyColorWithNotOpacityThink,
                fontSize: 10,
              ),
        ),
      ],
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

  BlocConsumer<HomeCubit, HomeState> genderDropdownButton() {
    return BlocConsumer<HomeCubit, HomeState>(
                  buildWhen: (previous, current){
                    return current is OnChangeBookForMeState ;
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
                                fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                                    ? 15
                                    : KSize.screenWidth > 400
                                    ? KSize.getProportionateScreenHeight(15)
                                    : KSize.screenHeight > 400
                                    ? KSize.getProportionateScreenWidth(15)
                                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
                                color: KColors.greyColorWithNotOpacityThink,
                              ),
                            ),
                            value: HomeCubit.get(context).gender,
                            underline:const SizedBox(),
                            icon: const Icon(Icons.arrow_drop_down),
                            items: HomeCubit.get(context).genders.map((gender) {
                              return DropdownMenuItem(
                                value: gender,
                                child: Text(
                                  gender,
                                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                    fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                                        ? 15
                                        : KSize.screenWidth > 400
                                        ? KSize.getProportionateScreenHeight(15)
                                        : KSize.screenHeight > 400
                                        ? KSize.getProportionateScreenWidth(15)
                                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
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
                    buildWhen: (previous, current){
                      return current is OnChangeBookForMeState ;
                    },
                    listener: (context, state) {},
                    builder: (context, state) {
                      return HomeCubit.get(context).bookForAnother
                          ? TextFieldWidget(
                        formKey: HomeCubit.get(context).ageGlobalKey,
                        controller: TextEditingController(),
                        enumTextField: EnumTextField.age,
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
                  controller: TextEditingController(),
                  enumTextField: EnumTextField.phone,
                  isCircularBoarder: false,
                )
              : Container();
        });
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

  Row checkBoxBookForAnother(BuildContext context) {
    return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BlocConsumer<HomeCubit, HomeState>(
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
  Container providerImageWidget(BuildContext context) {
    return Container(
      height: KSize.getProportionateScreenWidth(90),
      width: KSize.getProportionateScreenWidth(90),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.circle,
        image: HomeCubit.get(context).providerDetails.photo ==null ? null:DecorationImage(
          image: NetworkImage(
              HomeCubit.get(context).providerDetails.photo.toString()),
          fit: BoxFit.fitHeight,
        ),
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

  Align makeAppointmentButtonWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: KSize.getProportionateScreenWidth(24)),
        child:ButtonHome(
          state: "",
          child: const Text(KString.makeAppointmentButtonText),
          onPressed: () {
            // if (HomeCubit.get(context).bookForAnother) {
            //   if (!HomeCubit.get(context)
            //       .nameGlobalKey
            //       .currentState!
            //       .validate() ||
            //       !HomeCubit.get(context)
            //           .phoneGlobalKey
            //           .currentState!
            //           .validate() ||
            //       !HomeCubit.get(context)
            //           .ageGlobalKey
            //           .currentState!
            //           .validate() ||
            //       HomeCubit.get(context).gender == null
            //   ) {
            //     return;
            //   }
            //   FocusScope.of(context).unfocus();
            //   HomeCubit.get(context).nameGlobalKey.currentState!.save;
            //   HomeCubit.get(context)
            //       .phoneGlobalKey
            //       .currentState!
            //       .save;
            //   HomeCubit.get(context)
            //       .ageGlobalKey
            //       .currentState!
            //       .save;
            //   HomeCubit.get(context).confirmAppointment();
            //   KConstant.navigateToNextScreen(
            //       context, const AppointmentApprovedScreen());
            // } else {
            //   HomeCubit.get(context).confirmAppointment();
            //   KConstant.navigateToNextScreen(
            //       context, const AppointmentApprovedScreen());
            // }
            KConstant.navigateToNextScreen(
                      context, const AppointmentApprovedScreen());
          },
        ),
      ),
    );
  }
}
