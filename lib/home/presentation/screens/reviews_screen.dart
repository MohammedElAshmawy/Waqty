import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    print(KSize.screenHeight);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: KSize.getProportionateScreenWidth(24),
            vertical: KSize.getProportionateScreenHeight(20)),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            allReviewMethod(context),
            SizedBox(
              height: KSize.getProportionateScreenHeight(20),
            ),
            BlocConsumer<HomeCubit, HomeState>(
              listener: (context, state) {},
              builder: (context, state) {
                ///when state is error
                if (state is OnGetReviewsLoadingState) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: KColors.blackColor,
                    ),
                  );
                } else {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: KSize.getProportionateScreenHeight(20),
                      );
                    },
                    itemBuilder: (context, index) {
                      ///
                      return buildReview(context, index);
                    },
                    itemCount:
                        HomeCubit.get(context).providerDetails.review.length,
                  );
                }
              },
            ),
            SizedBox(
              height: KSize.getProportionateScreenHeight(30),
            ),
            ButtonHome(
              state: "",
              child: Text(KString.allReviewsButtonAgoText),
              onPressed: () {
                KConstant.navigateToNextScreen(context, WriteReviewScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  Text allReviewMethod(BuildContext context) {
    return Text(
      KString.allReviewsText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 24
                : KSize.getProportionateScreenWidth(24),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Widget buildReview(BuildContext context, int index) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: KSize.getProportionateScreenWidth(18),
        vertical: KSize.getProportionateScreenWidth(18),
      ),
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: KColors.greyOfWhite,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          providerDataAndReviewRate(context, index),
          SizedBox(height: KSize.getProportionateScreenHeight(30)),
          reviewText(context),
        ],
      ),
    );
  }

  Text reviewText(BuildContext context) {
    return Text(
      "Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage "
      "Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage "
      "Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage "
      "Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage "
      "Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage "
      "Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage ",
      // HomeCubit.get(context).providerDetails.review[index].review,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            height: 1.5,
            fontSize: KSize.screenWidth > 400
                ? 12
                : KSize.getProportionateScreenWidth(12),
            color: KColors.greyColorWithNotOpacityThink,
          ),
    );
  }

  Row providerDataAndReviewRate(BuildContext context, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[300],
          radius: KSize.screenWidth > 400
              ? 25
              : KSize.screenWidth > 350
                  ? 23
                  : 17,
          // backgroundImage: NetworkImage(provider.photo)
        ),
        SizedBox(width: KSize.getProportionateScreenWidth(20)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            providerName(context, index),
            SizedBox(height: KSize.getProportionateScreenHeight(5)),
            providerMajor(context, index),
          ],
        ),
        const Spacer(),
        rateWidget(context, index),
      ],
    );
  }

  Text providerMajor(BuildContext context, int index) {
    return Text(
      "${HomeCubit.get(context).getDaysLeft(index)}",
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 10
                : KSize.getProportionateScreenWidth(10),
            color: KColors.writeReviewColor,
          ),
    );
  }

  SizedBox providerName(BuildContext context, int index) {
    return SizedBox(
      width: KSize.screenWidth * .77 * .47,
      child: Text(
        HomeCubit.get(context).providerDetails.review[index].user.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 17
                  : KSize.getProportionateScreenWidth(17),
              color: KColors.babyDarkColor,
            ),
      ),
    );
  }

  Container rateWidget(BuildContext context, int index) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: KColors.rateColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            "${HomeCubit.get(context).providerDetails.review[index].rate.toDouble().toString()}",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: KSize.screenWidth > 400
                      ? 10
                      : KSize.getProportionateScreenWidth(10),
                  color: KColors.greenColor,
                ),
          ),
          Icon(
            Icons.star,
            color: KColors.greenColor,
            size: KSize.screenWidth > 400
                ? 15
                : KSize.getProportionateScreenWidth(15),
          ),
        ],
      ),
    );
  }
}
