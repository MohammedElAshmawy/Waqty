// import 'package:awesome_bottom_bar/widgets/inspired/inspired.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
// import 'package:wqty/core/utils/app_strings.dart';
//
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home:  MyHomePage(),
//     );
//   }
// }
//
// class MyHomePage extends StatelessWidget{
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("hello"),
//       ),
//       body: Container(
//         child: buildNoUpComingAppointment(context),
//       ),
//
//     );
//   }
//   Widget buildNoUpComingAppointment(BuildContext context) {
//     return Container(
//       height: 90.h,
//       padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h,),
//       decoration: BoxDecoration(
//         color: KColors.blackColorWithNotOpacity,
//         borderRadius: BorderRadius.circular(20.r),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           dateWidget(context),
//           SizedBox(width: 15.w,),
//           dataOfAppointmentNotFound(context),
//         ],
//       ),
//     );
//   }
//
//   Container dateWidget(BuildContext context) {
//     return Container(
//       height: 70.h,
//       width: 50.w,
//       padding: EdgeInsets.all(5.r),
//       decoration: BoxDecoration(
//         color: KColors.greenColor,
//         borderRadius: BorderRadius.circular(8.r),),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           dayDateWidget(context),
//           numberOfDateWidget(context),
//           monthDateWidget(context),
//         ],
//       ),
//     );
//   }
//
//   FittedBox dayDateWidget(BuildContext context) {
//     return FittedBox(
//       child: Text(
//         "${DateTime.now().weekday}",
//         style: Theme.of(context).textTheme.displayMedium!.copyWith(
//           fontSize: 10.sp,
//           color: KColors.blackColorWithNotOpacity,
//         ),
//       ),
//     );
//   }
//
//   FittedBox numberOfDateWidget(BuildContext context) {
//     return FittedBox(
//       child: Text(
//         "${DateTime.now().day}",
//         style: Theme.of(context).textTheme.headlineLarge!.copyWith(
//           fontSize: 16.sp,
//           color: KColors.blackColorWithNotOpacity,
//         ),
//       ),
//     );
//   }
//
//   FittedBox monthDateWidget(BuildContext context) {
//     return FittedBox(
//       child: Text(
//           "${DateTime.now().month}",
//           style: Theme.of(context).textTheme.headlineLarge!.copyWith(
//           fontSize: 12.sp,
//           color: KColors.blackColorWithNotOpacity,
//         ),
//       ),
//     );
//   }
//
//   Container dataOfAppointmentNotFound(BuildContext context) {
//     return Container(
//       ///
//       width: 110.w,
//       color: Colors.transparent,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           noUpcomingAppointment(context),
//           SizedBox(height: 3.h),
//           providerMajorWidget(context),
//         ],
//       ),
//     );
//   }
//
//   Text noUpcomingAppointment(BuildContext context) {
//     return Text(
//       "No Upcoming appointment",
//       maxLines: 1,
//       overflow: TextOverflow.ellipsis,
//       style: Theme.of(context).textTheme.headlineLarge!.copyWith(
//         fontSize: 15.sp,
//         color: KColors.whiteColor,
//       ),
//     );
//   }
//
//   Text providerMajorWidget(BuildContext context) {
//     return Text(
//       "make one now !",
//       maxLines: 1,
//       overflow: TextOverflow.ellipsis,
//       style: Theme.of(context).textTheme.headlineMedium!.copyWith(
//         fontSize: 8.sp,
//         color: KColors.whiteThinkColor,
//       ),
//     );
//   }
//
//
//
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      itemBuilder: (BuildContext context) {
        return <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: 'option1',
            child: Text('Option 1'),
          ),
          PopupMenuItem<String>(
            value: 'option2',
            child: Text('Option 2'),
          ),
          PopupMenuItem<String>(
            value: 'nestedMenu',
            child: Text('Nested Menu'),
          ),
        ];
      },
      onSelected: (String value) {
        if (value == 'option1') {
          // Handle Option 1 selection
        } else if (value == 'option2') {
          // Handle Option 2 selection
        } else if (value == 'nestedMenu') {
          // Open the nested menu
          showNestedMenu(context);
        }
      },
    );
  }

  void showNestedMenu(BuildContext context) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay = Overlay.of(context)!.context.findRenderObject() as RenderBox;
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
      ),
      Offset.zero & overlay.size,
    );

    final nestedMenu = PopupMenuButton<String>(
      itemBuilder: (BuildContext context) {
        return <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: 'nestedOption1',
            child: Text('Nested Option 1'),
          ),
          PopupMenuItem<String>(
            value: 'nestedOption2',
            child: Text('Nested Option 2'),
          ),
        ];
      },
      onSelected: (String value) {
        // Handle nested menu item selection
        if (value == 'nestedOption1') {
          // Handle Nested Option 1 selection
        } else if (value == 'nestedOption2') {
          // Handle Nested Option 2 selection
        }
      },
    );
    //
    // showMenu(
    //   context: context,
    //   position: position,
    //   items: [
    //     nestedMenu,
    //   ],
    // );
  }
}