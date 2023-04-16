import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class AppointmentConfirmation extends StatelessWidget {
  const AppointmentConfirmation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        title: Text(
          "Confirmation",
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 20,
                color: KColors.blackColor,
              ),
          // style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 90,
                width: 90,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage("assets/images/doctor.png"),
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Dr. Peter",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 20,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              SizedBox(height: 5),
              Text(
                "Physiatrist",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 16,
                      color: KColors.greyColorWithNotOpacityThink,
                    ),
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    value: true,
                    activeColor: KColors.greenColor,
                    onChanged: (value) {},
                  ),
                  Text(
                    "I book for another one",
                    style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          fontSize: 14,
                          color: KColors.blackColor,
                        ),
                  ),
                ],
              ),
              Form(
                  child: TextFormField(
                decoration: InputDecoration(
                  hintStyle: Theme.of(context).textTheme.headline1!.copyWith(
                        fontSize: 16,
                        color: KColors.blackColor.withOpacity(.9),
                      ),
                  labelText: "Name *",
                  labelStyle: Theme.of(context).textTheme.headline1!.copyWith(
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
                  errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                    color: Colors.red,
                  )),
                ),
              )),
              SizedBox(
                height: 10,
              ),
              Form(
                  child: TextFormField(
                decoration: InputDecoration(
                  hintStyle: Theme.of(context).textTheme.headline1!.copyWith(
                        fontSize: 16,
                        color: KColors.blackColor.withOpacity(.9),
                      ),
                  prefix:  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("+20 ",style:Theme.of(context).textTheme.headline1!.copyWith(
                          fontSize: 16,
                          color: KColors.blackColor,
                        ),),
                        Icon(Icons.arrow_drop_down,size: 15,color: KColors.blackColor,),
                      ],
                    ),
                  // prefixText: "dd",
                  // prefix: Text("dddd "),
                  labelText: "Phone Number *",
                  labelStyle: Theme.of(context).textTheme.headline1!.copyWith(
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
                  errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                    color: Colors.red,
                  )),
                ),
              )),
              SizedBox(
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
              SizedBox(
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
                  SizedBox(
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
              SizedBox(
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
                  SizedBox(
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
              SizedBox(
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
              SizedBox(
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
              SizedBox(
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
                  Text("150 EGP",style: Theme.of(context).textTheme.subtitle1!.copyWith(
                    fontSize: 16,
                    color: KColors.blackColor,
                  ),),

                ],
              ),
              SizedBox(
                height: 30,
              ),
              ButtonHome(
                state: "",
                child: Text("Confirm Appointment"),
                onPressed: () {
                  print(111);
                },
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
