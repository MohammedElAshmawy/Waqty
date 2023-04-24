import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';

class ScheduleDetailsScreen extends StatelessWidget {
  const ScheduleDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          ///
          backgroundColor: KColors.whiteColor,
          elevation: 0,
          pinned: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
              size: 24,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          expandedHeight: 340,
          flexibleSpace: FlexibleSpaceBar(
            background: Image.asset(
              "assets/images/doctor.png",
              fit: BoxFit.fill,
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (BuildContext context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        "Dr. Peter",
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                              fontSize: 20,
                              color: KColors.blackColorWithNotOpacity,
                            ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Physiatrist",
                        style: Theme.of(context).textTheme.headline1!.copyWith(
                              fontSize: 16,
                              color: KColors.greyColorWithNotOpacityThink,
                            ),
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Text("Date"),
                          Spacer(),
                          Text("15 Sep 2023"),
                        ],
                      ),
                      Divider(
                        color: Colors.grey.withOpacity(.4),
                      ),
                      Row(
                        children: [
                          Text("Slots"),
                          Spacer(),
                          Text("Afternoon"),
                        ],
                      ),
                      Divider(
                        color: Colors.grey.withOpacity(.4),
                      ),
                      Row(
                        children: [
                          Text("Time"),
                          Spacer(),
                          Text("12.30 PM"),
                        ],
                      ),
                      Divider(
                        color: Colors.grey.withOpacity(.4),
                      ),
                      Row(
                        children: [
                          Text("Your turn"),
                          Spacer(),
                          Text("15"),
                        ],
                      ),
                      Divider(
                        color: Colors.grey.withOpacity(.4),
                      ),
                      Row(
                        children: [
                          Text("Current appointment"),
                          Spacer(),
                          Text("3"),
                        ],
                      ),
                      Divider(
                        color: Colors.grey.withOpacity(.4),
                      ),
                      Text("Your approximate waiting time is"),
                      Text("05hr. 30min. 20sec"),
                      FloatingActionButton(
                        backgroundColor: Colors.white,
                        elevation: 10,
                        shape: CircleBorder(),
                        child: Icon(Icons.call),
                        onPressed: (){},
                      ),
                      SizedBox(height: 20,),
                      ///
                    ]),
              );
            },
            childCount: 1,
          ),
        )
      ]),
    );
  }
}
