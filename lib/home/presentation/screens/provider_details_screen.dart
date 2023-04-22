import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmore/readmore.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/make_appointment_screen.dart';
import 'package:wqty/home/presentation/screens/reviews_screen.dart';
import 'package:wqty/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({Key? key}) : super(key: key);

  void openGoogleMaps(double latitude, double longitude) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    try{
      if (await canLaunchUrl(Uri.parse(url))) {
        ///
        await launchUrl(Uri.parse(url),mode: LaunchMode.inAppWebView);
      } else {
        throw 'Could not open Google Maps';
      }
    }catch(error){
      print(error);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is OnGetProviderDetailsLoadingState) {
            return Center(
              child: CircularProgressIndicator(
                color: KColors.blackColor,
              ),
            );
          } else {
            var providerDetails = HomeCubit.get(context).providerDetails;
            // print(HomeCubit.get(context).providerDetails.review[0].createdAt.substring(0,HomeCubit.get(context).providerDetails.review[0].createdAt.indexOf("T")));
            // print(providerDetails.review.length);
            return CustomScrollView(
              slivers: [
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           const SizedBox(
                              height: 20,
                            ),
                            Text(
                              // providerDetails.name,
                              HomeCubit.get(context).providerDetails.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .subtitle1!
                                  .copyWith(
                                    fontSize: 20,
                                    color: KColors.blackColorWithNotOpacity,
                                  ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Physiatrist",
                              style: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(
                                    fontSize: 16,
                                    color: KColors.greyColorWithNotOpacityThink,
                                  ),
                            ),
                            SizedBox(height: 30),
                            Row(
                              children: [
                                Flexible(
                                  flex: 6,
                                  child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 30,
                                          height: 30,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: KColors.whiteColor,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Icon(
                                            Icons.star,
                                            color: KColors.yellowColor,
                                            size: 15,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: SizedBox(),
                                        ),
                                        Expanded(
                                          flex: 12,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Rating",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headline1!
                                                    .copyWith(
                                                      fontSize: 10,
                                                      color: KColors
                                                          .greyColorWithNotOpacityThink,
                                                    ),
                                              ),
                                              Text(
                                                "4.0 out of 5.0",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .subtitle2!
                                                    .copyWith(
                                                      fontSize: 12,
                                                      color: KColors
                                                          .blackColorWithNotOpacity,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                ),
                                Flexible(
                                  flex: 5,
                                  child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 30,
                                          height: 30,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Icon(
                                            Icons.people,
                                            color: KColors.blueColor,
                                            size: 15,
                                          ),
                                        ),
                                        Expanded(flex: 1, child: SizedBox()),
                                        Expanded(
                                          flex: 12,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Clients",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headline1!
                                                    .copyWith(
                                                      fontSize: 10,
                                                      color: KColors
                                                          .greyColorWithNotOpacityThink,
                                                    ),
                                              ),
                                              Text(
                                                "500+",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .subtitle2!
                                                    .copyWith(
                                                      fontSize: 12,
                                                      color: KColors
                                                          .blackColorWithNotOpacity,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              "About",
                              style: Theme.of(context)
                                  .textTheme
                                  .subtitle1!
                                  .copyWith(
                                    fontSize: 20,
                                    color: KColors.blackColorWithNotOpacity,
                                  ),
                            ),
                            SizedBox(height: 10),
                            ReadMoreText(
                              'Physical Medicine and Rehabilitation (PM&R) physicians, also known as physiatrists, treat a wide variety of medical conditions affecting,treat a wide variety of medical conditions affecting  ',
                              trimLines: 2,
                              colorClickableText: Colors.pink,
                              trimMode: TrimMode.Line,
                              trimCollapsedText: 'Read more',
                              trimExpandedText: 'Read less',
                              style: Theme.of(context)
                                  .textTheme
                                  .headline1!
                                  .copyWith(
                                    fontSize: 14,
                                    color: KColors.greyColorWithNotOpacityThink,
                                  ),
                              moreStyle: Theme.of(context)
                                  .textTheme
                                  .subtitle2!
                                  .copyWith(
                                    fontSize: 14,
                                    color: KColors.blackColorWithNotOpacity,
                                    decoration: TextDecoration.underline,
                                  ),
                              lessStyle: Theme.of(context)
                                  .textTheme
                                  .subtitle2!
                                  .copyWith(
                                    fontSize: 14,
                                    color: KColors.blackColorWithNotOpacity,
                                    decoration: TextDecoration.underline,
                                  ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              "Location",
                              style: Theme.of(context)
                                  .textTheme
                                  .subtitle1!
                                  .copyWith(
                                    fontSize: 20,
                                    color: KColors.blackColorWithNotOpacity,
                                  ),
                            ),
                            SizedBox(height: 10),
                            ///

                            GestureDetector(
                              onTap: (){
                                openGoogleMaps(-3.823216,-38.481700);
                                print("hello ahmed");
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset("assets/images/map_img.png"),
                                  SizedBox(
                                    height: 42,
                                    width: 42,
                                    child: CustomPaint(
                                      painter: PPPPainter(),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                  image: AssetImage("assets/images/doctor.png")
                                              ),
                                              border: Border.all(
                                                color: Colors.green,
                                                width: 2,
                                              ),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Review",
                                  style: Theme.of(context)
                                      .textTheme
                                      .subtitle1!
                                      .copyWith(
                                        fontSize: 20,
                                        color: KColors.forgetPasswordColor,
                                      ),
                                ),
                                ///
                                BlocConsumer<HomeCubit, HomeState>(
                                    listener: (context, state) {},
                                    builder: (context, state) {
                                      if (HomeCubit.get(context).providerDetails.review.length == 0) {
                                        return Container();
                                      } else {
                                        return InkWell(
                                          onTap: () {
                                            ///
                                            KConstant.navigateToNextScreen(
                                                context, AllReviewsScreen());
                                          },
                                          child: Text(
                                            "See all",
                                            style: Theme.of(context)
                                                .textTheme
                                                .headline1!
                                                .copyWith(
                                                  fontSize: 12,
                                                  color: KColors
                                                      .blackColorWithNotOpacity,
                                                ),
                                          ),
                                        );
                                      }
                                    }),
                              ],
                            ),
                            SizedBox(height: 10),
                            BlocConsumer<HomeCubit, HomeState>(
                              listener: (context, state) {},
                              builder: (context, state) {
                                return buildAllReviews(context);
                              },
                            ),
                           const SizedBox(
                              height: 20,
                            ),
                            ButtonHome(
                              state: "",
                              child: const Text(KString.providerDetailsButtonText),
                              onPressed: () {
                                HomeCubit.get(context).getSlotsAndTime("${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
                                KConstant.navigateToNextScreen(
                                    context, MakeAppointmentScreen());
                              },
                            ),
                            SizedBox(
                              height: 30,
                            ),
                          ],
                        ),
                      );
                    },
                    childCount: 1,
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Container buildAllReviews(context) {
    return Container(
      height: 160,
      ///
      child: HomeCubit.get(context).providerDetails.review.length == 0
          ? InkWell(
              onTap: () {
                ///
                KConstant.navigateToNextScreen(context, WriteReviewScreen());
              },
              child: Center(
                  child: Text(
                      "No Reviews Yet ${HomeCubit.get(context).providerDetails.id}")))
          : ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              physics: BouncingScrollPhysics(),
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 10,
                );
              },
              itemBuilder: (context, index) {
                return buildReview(context, index);
              },
              itemCount: HomeCubit.get(context).providerDetails.review.length,
            ),
    );
  }

  Widget buildReview(BuildContext context, int index) {
    // HomeCubit.get(context).getDaysLeft(index);
    return Container(
      width: 290,
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: KColors.greyOfWhite,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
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
                    SizedBox(
                      width: 130,
                      child: Text(
                        HomeCubit.get(context)
                            .providerDetails
                            .review[index]
                            .user
                            .name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                              fontSize: 14,
                              color: KColors.forgetPasswordColor,
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "${HomeCubit.get(context).getDaysLeft(index)}",
                      style: Theme.of(context).textTheme.headline1!.copyWith(
                            fontSize: 10,
                            color: KColors.greyColorWithNotOpacityThink,
                          ),
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  alignment: Alignment.center,
                  height: 25,
                  width: 50,
                  decoration: BoxDecoration(
                    color: KColors.rateColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        HomeCubit.get(context)
                            .providerDetails
                            .review[index]
                            .rate
                            .toDouble()
                            .toString(),
                        style: Theme.of(context).textTheme.subtitle2!.copyWith(
                              fontSize: 10,
                              color: KColors.greenColor,
                            ),
                      ),
                      Icon(
                        Icons.star,
                        color: KColors.greenColor,
                        size: 15,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Text(
              HomeCubit.get(context).providerDetails.review[index].review,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headline1!.copyWith(
                    height: 1.4,
                    fontSize: 12,
                    color: KColors.greyColorWithNotOpacityThink,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
class PPPPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {

    Path path_0 = Path();
    path_0.moveTo(6.14214,34.4264);
    path_0.cubicTo(-1.66835,26.616,-1.66835,13.9527,6.14214,6.14217);
    path_0.lineTo(6.14214,6.14217);
    path_0.cubicTo(13.9526,-1.66832,26.6159,-1.66832,34.4264,6.14217);
    path_0.lineTo(34.4264,6.14217);
    path_0.cubicTo(42.2369,13.9527,42.2369,26.616,34.4264,34.4264);
    path_0.lineTo(20.2843,48.5686);
    path_0.lineTo(6.14214,34.4264);
    path_0.close();

    Paint paint_0_fill = Paint()..style=PaintingStyle.fill;
    paint_0_fill.color = Color(0xffFAFAFF).withOpacity(1.0);
    canvas.drawPath(path_0,paint_0_fill);


  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}