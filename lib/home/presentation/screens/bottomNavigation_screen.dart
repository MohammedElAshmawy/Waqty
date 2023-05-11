import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:motion_tab_bar_v2/motion-tab-bar.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/home/presentation/controller/cuibit/bottom_nav_bar_cubit.dart';
import 'package:wqty/home/presentation/controller/state/bottom_nav_bar_state.dart';



class BottomNavigationScreen extends StatelessWidget {
  const BottomNavigationScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    MediaQueryData queryData = MediaQuery.of(context);
    KSize().init(context);
    print(KSize.getProportionateScreenWidth(90));
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.notifications,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {},
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("LOCATION",
                    style: TextStyle(fontSize: 12, color: HexColor("62627B"))),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: HexColor("111719"),
                  size: 20,
                ),
              ],
            ),
            Text(
              "Cairo,Egypt",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: HexColor("0A2640"),
              ),
            ),
          ],
        ),
        actions: [
          InkWell(
            child: CircleAvatar(
              backgroundColor: Colors.black,
            ),
            onTap: () {},
          ),
          SizedBox(
            width: 24,
          ),
        ],
        centerTitle: true,
      ),

      body:BlocConsumer<BottomNavBarCubit,BottomNavBarState>(
        builder: ( context,state){
          return  KConstant.bottomNavBarBodyList[BottomNavBarCubit.get(context).currentIndex];
        },
        listener:  ( context,state){},
      ),
      bottomNavigationBar: MotionTabBar(
        initialSelectedTab: "Home",
        labels: const ["Home", "Schedule", "Nearby Places", "Settings"],
        icons: const [
          Icons.home,
          Icons.calendar_month,
          Icons.location_on,
          Icons.settings
        ],
        tabSize: 50,
        tabBarColor: Colors.white,
        textStyle: const TextStyle(
          fontSize: 12,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
        tabIconColor: HexColor("A19FB4"),
        tabSelectedColor: HexColor("0A2640"),
        tabIconSelectedColor: Colors.white,
        tabIconSize: 26.0,
        tabIconSelectedSize: 28.0,
        onTabItemSelected: (int value) {
          BottomNavBarCubit.get(context).changeIndex(value);
         print(value);
        },
      ),
    );
  }

  Widget buildUpComingAppointment() {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: HexColor("0A2640"),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 84,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(8)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Monday"),
                Text("16"),
                Text("Dec"),
              ],
            ),
          ),
          Container(
            width: 130,
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Dr.Mohammed ",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "Dental Specialist",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      Icons.access_time,
                      color: Colors.white,
                      size: 15,
                    ),
                    Text(
                      "11:00 - 12:00 PM",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.greenAccent,
          ),
        ],
      ),
    );
  }

  Widget buildSearchWidget(context) {
    return Form(
      // key: gl,
      child: TextFormField(
        textInputAction: TextInputAction.done,
        // controller: tx,
        cursorColor: Colors.black45,
        textAlign: TextAlign.start,
        enableSuggestions: true,
        keyboardType: TextInputType.text,
        style: Theme.of(context).textTheme.headline4,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search),
          suffixIcon: Icon(Icons.filter_1_outlined),
          hintText: "Search ",
          hintStyle: Theme.of(context).textTheme.headline4,
          contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
          filled: true,
          fillColor: KColors.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }

  Widget buildCategory() {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: HexColor("F2F3FF"),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Image.asset(""),
          Icon(
            Icons.hail,
            color: Colors.black,
          ),
          Text("Clinics"),
        ],
      ),
    );
  }

  Widget buildPopular() {
    return Container(
      height: 160,
      width: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: HexColor("F5F1FE"),
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                    Text("Dr.Peter",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Physiatrist\t\t\t\t\t\t"),
                        Text(
                          " 4.0",
                          style: TextStyle(color: Colors.greenAccent),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.greenAccent,
                          size: 10,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Text("Date & Time"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  width: 130,
                  decoration: BoxDecoration(
                    color: HexColor("FAFAFF"),
                    borderRadius: BorderRadius.circular(6),
                  ),

                  // color: HexColor("FAFAFF"),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 20,
                        color: HexColor("62627B"),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text("20 Dec 2022"),
                    ],
                  ),
                ),
                // SizedBox(width: 10,),
                Container(
                  height: 45,
                  width: 110,
                  decoration: BoxDecoration(
                    color: HexColor("FAFAFF"),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  // color: HexColor("FAFAFF"),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time_filled_outlined,
                        size: 20,
                        color: HexColor("62627B"),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text("12pm-5pm"),
                    ],
                  ),
                ),
                // Container(
                //   width: 40,
                //   color: Colors.grey,
                //   child: Row(
                //     children: [
                //       Icon(Icons.calendar_month_outlined),
                //       Text("20 Dec 2022"),
                //     ],
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// // Widget build(BuildContext context) {
// //   return Scaffold(
// //     body: Center(
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Text(HomeCubit.get(context).counter.toString()),
// //           Text("helloe"),
// //           // Text(bb.toString().padLeft(2,"0")),
// //           // // BlocConsumer<AuthenticationCubit, AuthenticationState>(
// //           // //   listener: (context, state) {},
// //           // //   builder: (context, state) {
// //           // //     return Text(
// //           // //         "${AuthenticationCubit.get(context).minutes.toString().padLeft(2,"0")}:${AuthenticationCubit.get(context).second.toString().padLeft(2,"0")}");
// //           // //   },
// //           // // ),
// //           // InkWell(
// //           //     // onTap: ()=>AuthenticationCubit.get(context).startTimer(),
// //           //     child: Text(" اللي هيدخل هنا هيزعل ")),
// //         ],
// //       ),
// //     ),
// //   );
// // }
