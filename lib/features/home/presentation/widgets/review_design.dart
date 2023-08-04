import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/home/domain/entities/providers_details/review.dart';

class ReviewDesign extends StatelessWidget {
  final Review review;
  final bool details;
  const ReviewDesign({required this.review,required this.details,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: !details? MediaQueryValues(context).width * .8:null,
      padding: EdgeInsets.symmetric(
        horizontal: 14.w,
        vertical: 14.h,
      ),
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: KColors.greyOfWhite,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          providerDataAndReviewRate(context),
          SizedBox(height: 10.h),
          reviewText(context),
        ],
      ),
    );
  }
  Row providerDataAndReviewRate(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipOval(
          child: CachedNetworkImage(
            width: 50.r,
            height: 50.r,
            fit: BoxFit.fill,
            imageUrl: review.user.photo,
            placeholder: (context, url) => Center(
              child: CircularProgressIndicator(
                color: KColors.blackColorMediumSize,
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: KColors.greenColor,
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            providerName(context),
            SizedBox(height: 5.h),
            reviewDaysLeftWidget(context),
          ],
        ),
        const Spacer(),
        rateWidget(context),
      ],
    );
  }

  SizedBox providerName(BuildContext context) {
    return SizedBox(
      width: 140.w,
      child: Text(
        review.user.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          fontSize: 14.sp,
          color: KColors.blackColorMediumSize,
        ),
      ),
    );
  }

  Text reviewDaysLeftWidget(BuildContext context) {
    return Text(
      KConstant.getDaysOrMonthsLeft(
          review.createdAt.substring(0,review.createdAt.indexOf("T")),
          review.createdAt.substring(review.createdAt.indexOf("T")+1,review.createdAt.indexOf("."))),
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 10.sp,
        color: KColors.writeReviewColor,
      ),
    );
  }

  Container rateWidget(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: KColors.rateColor,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            review.rate.toDouble().toStringAsFixed(1),
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 10.sp,
              color: KColors.greenColor,
            ),
          ),
          Icon(
            Icons.star,
            color: KColors.greenColor,
            size: 10.r,
          ),
        ],
      ),
    );
  }

  Text reviewText(BuildContext context) {
    return Text(
      review.description,
      maxLines: !details?1:1000,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        height: 1.5,
        fontSize: 12.sp,
        color: KColors.resentInColor,
      ),
    );
  }
}


