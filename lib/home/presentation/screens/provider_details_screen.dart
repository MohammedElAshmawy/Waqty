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
import 'package:wqty/home/presentation/widgets/location_paint.dart';
import 'package:wqty/home/presentation/widgets/review_design.dart';

class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: BlocConsumer<HomeCubit, HomeState>(
        buildWhen: (previous, current){
          if(current is OnGetProviderDetailsLoadingState ||
              current is OnGetProviderDetailsErrorState ||
              current is OnGetProviderDetailsSuccessState ||
              current is OnCatchErrorHomeState
          ){
            return true;
          }else{
            return false;
          }
        },
        listener: (context, state) {
          ///
        },
        builder: (context, state) {
          if (state is OnGetProviderDetailsLoadingState) {
            return Center(
              child: CircularProgressIndicator(
                color: KColors.blackColor,
              ),
            );
          } else {
            var providerDetails = HomeCubit.get(context).providerDetails;
            return Padding(
              padding: const EdgeInsets.only(bottom: 24,),
              child: Stack(
                children: [
                  CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        ///
                        backgroundColor: KColors.backgroundColor,
                        elevation: 0,
                        pinned: true,
                        leading: IconButton(
                          icon:  Icon(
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
                              padding: EdgeInsets.symmetric(
                                  horizontal: KSize.getProportionateScreenWidth(24)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  providerNameAndBudget(context, providerDetails),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(10)),
                                  majorText(providerDetails, context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(30)),
                                  ratingAndClients(context, providerDetails),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  aboutTextWidget(context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  readMoreTextWidget(providerDetails, context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  servicesTextWidget(context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  providerDetails.services!.isEmpty
                                      ? const Text("No Services Yet")
                                      : servicesDataWidget(providerDetails, context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  locationTextWidget(context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  locationOfProviderWidget(providerDetails),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(20)),
                                  reviewAndSeeAllWidget(context, providerDetails),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(10)),
                                  buildAllReviews(providerDetails,context),
                                  SizedBox(
                                      height: KSize.getProportionateScreenHeight(80)),
                                ],
                              ),
                            );
                          },
                          childCount: 1,
                        ),
                      ),
                    ],
                  ),
                  makeAppointmentButtonWidget(context),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  Align makeAppointmentButtonWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: KSize.getProportionateScreenWidth(24)),
        child: ButtonHome(
          state: "",
          child: const Text(KString.providerDetailsButtonText),
          onPressed: () {
            HomeCubit.get(context).onSelectedDay(DateTime.now());
            HomeCubit.get(context).getSlotsAndTime(
                "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
            KConstant.navigateToNextScreen(
                context, const MakeAppointmentScreen(newAppointmentID: null,));
          },
        ),
      ),
    );
  }

  Row reviewAndSeeAllWidget(BuildContext context, Provider providerDetails) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        reviewsTextWidget(context),
        providerDetails.reviews!.isEmpty
            ? Container()
            : seeAllReviewsWidget(context),
      ],
    );
  }

  InkWell seeAllReviewsWidget(BuildContext context) {
    return InkWell(
      onTap: () {
        KConstant.navigateToNextScreen(context, const AllReviewsScreen());
      },
      child: Text(
        KString.homeSeeAllText,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 12
                  : KSize.getProportionateScreenWidth(12),
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  Text reviewsTextWidget(BuildContext context) {
    return Text(
      KString.providerDetailsReviews,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 20
                : KSize.getProportionateScreenWidth(20),
            color: KColors.babyDarkColor,
          ),
    );
  }

  GestureDetector locationOfProviderWidget(Provider providerDetails) {
    return GestureDetector(
      onTap: () {
        if(providerDetails.longitude !=null &&providerDetails.latitude !=null){
          KConstant.openGoogleMaps(double.parse(providerDetails.latitude!),
              double.parse(providerDetails.longitude!));
        }

      },
      child: SizedBox(
        height: KSize.getProportionateScreenHeight(150),
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Image.asset(
                "assets/images/map_img.png",
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(
              height: 42,
              width: 42,
              child: CustomPaint(
                painter: LocationPainter(),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                            image: AssetImage("assets/images/doctor.png")),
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
    );
  }

  Wrap servicesDataWidget(Provider providerDetails, BuildContext context) {
    return Wrap(
      spacing: 15.0,
      runSpacing: 15.0,
      children: providerDetails.services!
          .map((e) => chipService(context, e.title.toString()))
          .toList(),
    );
  }

  Text locationTextWidget(BuildContext context) {
    return Text(
      KString.providerDetailsLocation,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 20
                : KSize.getProportionateScreenWidth(20),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Text servicesTextWidget(BuildContext context) {
    return Text(
      KString.providerDetailsServices,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 20
                : KSize.getProportionateScreenWidth(20),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  ReadMoreText readMoreTextWidget(
      Provider providerDetails, BuildContext context) {
    return ReadMoreText(
      providerDetails.description??"",
      trimMode: TrimMode.Line,
      trimCollapsedText: KString.providerDetailsReadMore,
      trimExpandedText: KString.providerDetailsReadLess,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 14
                : KSize.getProportionateScreenWidth(14),
            color: KColors.greyColorWithNotOpacityThink,
          ),
      moreStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 14
                : KSize.getProportionateScreenWidth(14),
            color: KColors.blackColorWithNotOpacity,
            decoration: TextDecoration.underline,
          ),
      lessStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 14
                : KSize.getProportionateScreenWidth(14),
            color: KColors.blackColorWithNotOpacity,
            decoration: TextDecoration.underline,
          ),
    );
  }

  Text aboutTextWidget(BuildContext context) {
    return Text(
      KString.providerDetailsAbout,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 20
                : KSize.getProportionateScreenWidth(20),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Row providerNameAndBudget(BuildContext context, Provider providerDetails) {
    return Row(
      children: [
        SizedBox(
          width: KSize.screenWidth * .4,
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
        moneyText(context, "${providerDetails.budget!.split(".")[0]}EGP"),
      ],
    );
  }

  SizedBox moneyText(BuildContext context, String text) {
    return SizedBox(
      width: KSize.screenWidth * .77 * .2,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: text,
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    color: KColors.greyColorWithNotOpacityThink,
                    fontSize: KSize.screenWidth > 400
                        ? 15
                        : KSize.screenWidth * .77 * .05,
                  ),
            ),
            TextSpan(
              text: KString.providersTextFee,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: KColors.greyColorWithNotOpacityThink,
                    fontSize: KSize.screenWidth > 400
                        ? 13
                        : KSize.screenWidth * .77 * .043,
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

  SizedBox rateAndUsers(
      BuildContext context, bool isRate, Provider providerDetails) {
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

  Column rateTextAndClients(
      bool isRate, BuildContext context, Provider providerDetails) {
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
        color: isRate ? KColors.yellowColor : KColors.blueColor,
        size: KSize.screenWidth > 400 ? 20 : KSize.screenWidth * .04,
      ),
    );
  }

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

  SizedBox buildAllReviews(Provider providerDetails,context) {
    return SizedBox(
      height: providerDetails.reviews!.isEmpty?50:120,
      child: providerDetails.reviews!.isEmpty
          ? noReviewsWidget(context)
          : reviewsWidget(providerDetails,context),
    );
  }

  ListView reviewsWidget(Provider providerDetails, context) {
    return ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            separatorBuilder: (context, index) {
              return SizedBox(
                width: KSize.getProportionateScreenHeight(20),
              );
            },
            itemBuilder: (context, index) {
              return SizedBox(
                width: KSize.screenWidth * .8,
                child: ReviewDesign(
                  details: true,
                  review:
                  providerDetails.reviews![index],
                ),
              );
            },
            itemCount: providerDetails.reviews!.length,
          );
  }

  InkWell noReviewsWidget(context) {
    return InkWell(
            onTap: () {
              KConstant.navigateToNextScreen(
                  context, const WriteReviewScreen());
            },
            child:const Center(
                child: Text(
                    "No Reviews Yet ")));
  }

}

