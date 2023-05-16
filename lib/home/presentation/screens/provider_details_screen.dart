import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmore/readmore.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/make_appointment_screen.dart';
import 'package:wqty/home/presentation/screens/reviews_screen.dart';
import 'package:wqty/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({Key? key}) : super(key: key);



  @override
  Widget build(BuildContext context) {
    KSize().init(context);

    return Scaffold(
      backgroundColor: KColors.backgroundColor,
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
                  backgroundColor: KColors.backgroundColor,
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
                        padding: EdgeInsets.symmetric(horizontal: KSize.getProportionateScreenWidth(24)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            providerNameAndBudget(context, providerDetails),
                            SizedBox(height:  KSize.getProportionateScreenHeight(10)),
                            majorText(providerDetails, context),
                            SizedBox(height: KSize.getProportionateScreenHeight(30)),
                            ratingAndClients(context, providerDetails),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            ///
                            Text(
                              "About",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge!
                                  .copyWith(
                                fontSize: KSize.screenWidth > 400
                                    ? 20
                                    : KSize.getProportionateScreenWidth(20),
                                color: KColors.blackColorWithNotOpacity,
                                  ),
                            ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            ReadMoreText(
                              'Physical Medicine and Rehabilitation (PM&R) physicians, also known as physiatrists, treat a wide variety of medical conditions affecting,treat a wide variety of medical conditions affecting  ',
                              trimMode: TrimMode.Line,
                              trimCollapsedText: KString.providerDetailsReadMore,
                              trimExpandedText: KString.providerDetailsReadLess,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium!
                                  .copyWith(
                                    fontSize: KSize.screenWidth>400?14:KSize.getProportionateScreenWidth(14),
                                    color: KColors.greyColorWithNotOpacityThink,
                                  ),
                              moreStyle: Theme.of(context)
                                  .textTheme
                                  .displayMedium!
                                  .copyWith(
                                fontSize: KSize.screenWidth>400?14:KSize.getProportionateScreenWidth(14),
                                color: KColors.blackColorWithNotOpacity,
                                    decoration: TextDecoration.underline,
                                  ),
                              lessStyle: Theme.of(context)
                                  .textTheme
                                  .displayMedium!
                                  .copyWith(
                                fontSize: KSize.screenWidth>400?14:KSize.getProportionateScreenWidth(14),
                                color: KColors.blackColorWithNotOpacity,
                                    decoration: TextDecoration.underline,
                                  ),
                            ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            Text(
                              "Services",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge!
                                  .copyWith(
                                fontSize: KSize.screenWidth > 400
                                    ? 20
                                    : KSize.getProportionateScreenWidth(20),
                                color: KColors.blackColorWithNotOpacity,
                              ),
                            ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            Wrap(
                              spacing: 15.0,
                              runSpacing: 15.0,
                              children: [
                                chipService(context,"Examination"),
                                chipService(context,"Re-Examination"),
                                chipService(context,"Suturing wounds"),
                                chipService(context,"wound dressing"),
                                chipService(context,"Emergency cases"),
                              ],
                            ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            Text(
                              "Location",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge!
                                  .copyWith(
                                fontSize: KSize.screenWidth > 400
                                    ? 20
                                    : KSize.getProportionateScreenWidth(20),
                                color: KColors.blackColorWithNotOpacity,
                              ),
                            ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            GestureDetector(
                                onTap: (){
                                  KConstant.openGoogleMaps(-3.823216,-38.481700);
                                  print("hello ahmed");
                                },
                              child: SizedBox(
                                height:200,
                                width:double.infinity,
                                child: Stack(
                                          alignment: Alignment.center,
                                          children: [

                                            Positioned.fill(
                                                child: Image.asset("assets/images/map_img.png",fit: BoxFit.fill,),
                                            ),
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
                                                        image:const DecorationImage(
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
                                ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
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
                                        color: KColors.babyDarkColor,
                                      ),
                                ),
                                ///
                                BlocConsumer<HomeCubit, HomeState>(
                                    listener: (context, state) {},
                                    builder: (context, state) {
                                      if (HomeCubit.get(context).providerDetails.review!.length == 0) {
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
                            SizedBox(height: KSize.getProportionateScreenHeight(10)),
                            ///..........///........///.......
                            ///
                            ///
                            ///
                            BlocConsumer<HomeCubit, HomeState>(
                              listener: (context, state) {},
                              builder: (context, state) {
                                return buildAllReviews(context);
                              },
                            ),
                            SizedBox(height: KSize.getProportionateScreenHeight(20)),
                            ButtonHome(
                              state: "",
                              child: const Text(KString.providerDetailsButtonText),
                              onPressed: () {
                                HomeCubit.get(context).getSlotsAndTime("${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
                                KConstant.navigateToNextScreen(
                                    context, MakeAppointmentScreen());
                              },
                            ),
                             SizedBox(height: KSize.getProportionateScreenHeight(30)),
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

  Row providerNameAndBudget(BuildContext context, Provider providerDetails) {
    return Row(
      children: [
        SizedBox(
          width: KSize.screenWidth*.6,
          child: Text(
            providerDetails.name,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontSize: KSize.screenWidth > 400
                      ? 20
                      : KSize.getProportionateScreenWidth(20),
                  color: KColors.blackColorWithNotOpacity,
                ),
          ),
        ),
        const Spacer(),
        moneyText(context, "${providerDetails.budget.split(".")[0]}EGP"),
      ],
    );
  }

  SizedBox moneyText(BuildContext context, String text) {
    return SizedBox(
      width: KSize.screenWidth*.77 * .2,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: text,
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: KColors.greyColorWithNotOpacityThink,
                fontSize: KSize.screenWidth > 400
                    ? 15
                    : KSize.screenWidth*.77 * .05,
              ),
            ),
            TextSpan(
              text: KString.providersTextFee,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: KColors.greyColorWithNotOpacityThink,
                fontSize: KSize.screenWidth > 400
                    ? 13
                    : KSize.screenWidth*.77 * .043,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.end,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
    );
  }

  Text majorText(Provider providerDetails, BuildContext context) {
    return Text(
      providerDetails.specialist ?? "",
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: KSize.screenWidth > 400
            ? 16
            : KSize.getProportionateScreenWidth(16),
        color: KColors.greyColorWithNotOpacityThink,
      ),
    );
  }

  Row ratingAndClients(BuildContext context, Provider providerDetails) {
    return Row(
      children: [
        rateAndUsers(context, true, providerDetails),
        const Spacer(),
        rateAndUsers(context, false, providerDetails),
        const Spacer()
      ],
    );
  }

  SizedBox rateAndUsers(BuildContext context,bool isRate,Provider providerDetails) {
    return SizedBox(
      width: KSize.screenWidth * .35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ratingIconWidget(isRate),
          rateTextAndClients(isRate, context, providerDetails),
        ],
      ),
    );
  }

  Column rateTextAndClients(bool isRate, BuildContext context, Provider providerDetails) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isRate ? "Rating" : "Clients",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? 10
                    : KSize.getProportionateScreenWidth(10),
                color: KColors.greyColorWithNotOpacityThink,
              ),
        ),
        Text(
          isRate
              ? "${providerDetails.averageRating == null ? 0 : providerDetails.averageRating.toDouble().toStringAsFixed(1)} ${KString.providerDetailsRating}"
              : "${providerDetails.appointmentsCount ?? 0}+",
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? 12
                    : KSize.getProportionateScreenWidth(12),
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
      ],
    );
  }

  Container ratingIconWidget(bool isRate) {
    return Container(
          width: KSize.screenWidth > 400 ? 40 : KSize.screenWidth * .08,
          height: KSize.screenWidth > 400 ? 40 : KSize.screenWidth * .08,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: KColors.whiteColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            isRate ? Icons.star : Icons.people,
            color:isRate ? KColors.yellowColor:KColors.blueColor,
            size: KSize.screenWidth > 400 ? 20 : KSize.screenWidth * .04,
          ),
        );
  }
///
  Chip chipService(BuildContext context, String text) {
    return Chip(
      labelPadding: const EdgeInsets.all(5.0),
      label: Text(
        text,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 14
                  : KSize.getProportionateScreenWidth(14),
            ),
      ),
      side: BorderSide(
        color: KColors.servicesBoarderColor,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      backgroundColor: KColors.servicesColor,
    );
  }


  Container buildAllReviews(context) {
    return Container(
      height: 160,
      ///
      child: HomeCubit.get(context).providerDetails.review!.length == 0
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
              itemCount: HomeCubit.get(context).providerDetails.review!.length,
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
                            .review![index]
                            .user
                            .name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                              fontSize: 14,
                              color: KColors.babyDarkColor,
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "hh4",
                      // "${HomeCubit.get(context).getDaysLeft(index)}",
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
                            .review![index]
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
              "dd",
              // HomeCubit.get(context).providerDetails.review[index].review,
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