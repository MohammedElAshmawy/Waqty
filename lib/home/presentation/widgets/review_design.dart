import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/home/domain/entities/providers_details/review.dart';

class ReviewDesign extends StatelessWidget {
  final Review review;
  final bool details;
  const ReviewDesign({required this.review,required this.details,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
          providerDataAndReviewRate(context),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          reviewText(context),
        ],
      ),
    );
  }
  Row providerDataAndReviewRate(BuildContext context) {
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
          backgroundImage: review.user.photo ==null ?null :NetworkImage(review.user.photo),
        ),
        SizedBox(width: KSize.getProportionateScreenWidth(20)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            providerName(context),
            SizedBox(height: KSize.getProportionateScreenHeight(5)),
            reviewDaysLeftWidget(context),
          ],
        ),
        const Spacer(),
        rateWidget(context),
      ],
    );
  }

  Text reviewDaysLeftWidget(BuildContext context) {
    return Text(
      KConstant.getDaysOrMonthsLeft(review.createdAt.substring(0,review.createdAt.indexOf("T"))),
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: KSize.screenWidth > 400
            ? 10
            : KSize.getProportionateScreenWidth(10),
        color: KColors.writeReviewColor,
      ),
    );
  }

  SizedBox providerName(BuildContext context) {
    return SizedBox(
      width: KSize.screenWidth * .77 * .47,
      child: Text(
        review.user.name,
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

  Container rateWidget(BuildContext context) {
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
            review.rate.toDouble().toStringAsFixed(1),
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

  Text reviewText(BuildContext context) {
    return Text(
      review.description,
      maxLines: details?1:1000,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        height: 1.5,
        fontSize: KSize.screenWidth > 400
            ? 12
            : KSize.getProportionateScreenWidth(12),
        color: KColors.greyColorWithNotOpacityThink,
      ),
    );
  }
}


