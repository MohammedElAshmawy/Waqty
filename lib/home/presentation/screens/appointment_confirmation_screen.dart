import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/appointment_approved_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class AppointmentConfirmation extends StatelessWidget {
   AppointmentConfirmation({Key? key}) : super(key: key);
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
          style: Theme.of(context).textTheme.subtitle1!.copyWith(
                fontSize: 20,
                color: KColors.blackColorWithNotOpacity,
              ),
          // style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(
                height: 20,
              ),
              Container(
                height: 90,
                width: 90,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage("assets/images/doctor.png"),
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Dr. Peter",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 20,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              const SizedBox(height: 5),
              Text(
                "Physiatrist",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 16,
                      color: KColors.greyColorWithNotOpacityThink,
                    ),
              ),
              const SizedBox(height: 10),
              Row(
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
                          print(value);
                        },
                      );
                    },
                  ),
                  Text(
                    KString.confirmAppointmentAnotherOne,
                    style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          fontSize: 14,
                          color: KColors.blackColor,
                        ),
                  ),
                ],
              ),

              BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    return HomeCubit.get(context).bookForAnother
                        ? Form(
                            key: HomeCubit.get(context).nameGlobalKey,
                            child: TextFormField(
                              keyboardType: TextInputType.name,
                              controller: HomeCubit.get(context)
                                  .nameConfirmTextEditingController,
                              validator: (String? value) {
                                if (value!.isEmpty) {
                                  return "Enter Name";
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .headline1!
                                    .copyWith(
                                      fontSize: 16,
                                      color: KColors.blackColor.withOpacity(.9),
                                    ),
                                labelText: "Name *",
                                labelStyle: Theme.of(context)
                                    .textTheme
                                    .headline1!
                                    .copyWith(
                                      fontSize: 16,
                                      color:
                                          KColors.blackColor.withOpacity(.54),
                                    ),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                  color: KColors.blackColor.withOpacity(.12),
                                )),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                  color: KColors.blackColor.withOpacity(.12),
                                )),
                                errorBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(
                                  color: Colors.red,
                                )),
                              ),
                            ),
                          )
                        : Container();
                  }),
              const SizedBox(
                height: 10,
              ),
              BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    return HomeCubit.get(context).bookForAnother
                        ? Form(
                            key: HomeCubit.get(context).phoneGlobalKey,
                            child: TextFormField(
                              keyboardType: TextInputType.phone,
                              controller: HomeCubit.get(context)
                                  .phoneConfirmTextEditingController,
                              validator: (String? value) {
                                if (value!.isEmpty ||
                                    (value.length != 11 &&
                                        value.length != 10)) {
                                  return "Enter right Phone";
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .headline1!
                                    .copyWith(
                                      fontSize: 16,
                                      color: KColors.blackColor.withOpacity(.9),
                                    ),
                                prefix: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "+20 ",
                                      style: Theme.of(context)
                                          .textTheme
                                          .headline1!
                                          .copyWith(
                                            fontSize: 16,
                                            color: KColors.blackColor,
                                          ),
                                    ),
                                    Icon(
                                      Icons.arrow_drop_down,
                                      size: 15,
                                      color: KColors.blackColor,
                                    ),
                                  ],
                                ),
                                labelText: "Phone Number *",
                                labelStyle: Theme.of(context)
                                    .textTheme
                                    .headline1!
                                    .copyWith(
                                      fontSize: 16,
                                      color:
                                          KColors.blackColor.withOpacity(.54),
                                    ),
                                enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                  color: KColors.blackColor.withOpacity(.12),
                                )),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                  color: KColors.blackColor.withOpacity(.12),
                                )),
                                errorBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(
                                  color: Colors.red,
                                )),
                              ),
                            ),
                          )
                        : Container();
                  }),
              const SizedBox(
                height: 10,
              ),
              BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return HomeCubit.get(context).bookForAnother
                      ? Container(
                    color: Colors.white,
                        child: DropdownButton<String>(
                            dropdownColor: Colors.white,
                            isExpanded: true,
                            hint: Text(
                              "Gender *",
                              style: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(
                                      fontSize: 16,
                                      color: KColors.blackColor.withOpacity(.54)),
                            ),
                            value: HomeCubit.get(context).gender,
                            underline:const SizedBox(),
                            icon: const Icon(Icons.arrow_drop_down),
                            items: HomeCubit.get(context).genders.map((gender) {
                              return DropdownMenuItem(
                                value: gender,
                                child: Text(
                                  gender,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headline1!
                                      .copyWith(
                                          fontSize: 16,
                                          color: KColors.blackColor
                                              .withOpacity(.54)),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              HomeCubit.get(context).choseGender(value!);
                            }),
                      )
                      : Container();
                },
              ),
              ///
              Divider(color: Colors.grey.withOpacity(.4),),
              BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    return HomeCubit.get(context).bookForAnother
                        ? Form(
                      key: HomeCubit.get(context).ageGlobalKey,
                            child: TextFormField(
                            keyboardType: TextInputType.number,
                            controller: HomeCubit.get(context).ageConfirmTextEditingController,
                            validator: (String? value) {
                              if (value!.isEmpty) {
                                return "Enter The age";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintStyle: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(
                                    fontSize: 16,
                                    color: KColors.blackColor.withOpacity(.9),
                                  ),
                              labelText: "Age *",
                              labelStyle: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(
                                    fontSize: 16,
                                    color: KColors.blackColor.withOpacity(.54),
                                  ),
                              enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                color: KColors.blackColor.withOpacity(.12),
                              )),
                              focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                color: KColors.blackColor.withOpacity(.12),
                              )),
                              errorBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                color: Colors.red,
                              )),
                            ),
                          ))
                        : Container();
                  }),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Booking details",
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 16,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.calendar_month_rounded,
                    size: 20,
                    color: KColors.greyColorWithNotOpacityThink,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "20 Dec 2022",
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                          color: KColors.greyColorWithNotOpacityThink,
                          fontSize: 10,
                        ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.access_time_filled_outlined,
                    size: 20,
                    color: KColors.greyColorWithNotOpacityThink,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "12pm-5pm",
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                          color: KColors.greyColorWithNotOpacityThink,
                          fontSize: 10,
                        ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Appointment Type",
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 16,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  "Re-Examination",
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.headline1!.copyWith(
                        color: KColors.appointmentConfirmationColor,
                        fontSize: 10,
                      ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Appointment Price",
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                          fontSize: 16,
                          color: KColors.blackColorWithNotOpacity,
                        ),
                  ),
                  Text(
                    "150 EGP",
                    style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          fontSize: 16,
                          color: KColors.blackColor,
                        ),
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return ButtonHome(
                    state: "",
                    child: const Text(KString.makeAppointmentButtonText),
                    onPressed: () {
                      if (HomeCubit.get(context).bookForAnother) {
                        if (!HomeCubit.get(context)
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
                            HomeCubit.get(context).gender == null
                        ) {
                          return;
                        }
                        FocusScope.of(context).unfocus();
                        HomeCubit.get(context).nameGlobalKey.currentState!.save;
                        HomeCubit.get(context)
                            .phoneGlobalKey
                            .currentState!
                            .save;
                        HomeCubit.get(context)
                            .ageGlobalKey
                            .currentState!
                            .save;
                        HomeCubit.get(context).confirmAppointment();
                        KConstant.navigateToNextScreen(
                            context, const AppointmentApprovedScreen());
                      } else {
                        HomeCubit.get(context).confirmAppointment();
                        KConstant.navigateToNextScreen(
                            context, const AppointmentApprovedScreen());
                      }
                    },
                  );
                },
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
