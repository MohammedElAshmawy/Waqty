import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';

class ProviderDesign extends StatelessWidget {
  final Provider provider;

  const ProviderDesign({required this.provider, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        HomeCubit.get(context).getProviderDetails(provider.id);
        KConstant.navigateToNextScreen(context, const ProviderDetailsScreen());
      },
      child: Container(
        padding: EdgeInsets.only(
          right: 20.w,
          left: 16.w,
          top: 20.h,
          bottom: 25.h,
        ),
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            providerDataAndMoneyWidget(context),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                dateAndTimeWidget(context, true),
                SizedBox(
                  width: KSize.getProportionateScreenWidth(20),
                ),
                dateAndTimeWidget(context, false),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row providerDataAndMoneyWidget(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
            backgroundColor: Colors.grey[300],
            radius: 25.r,
            backgroundImage:
                provider.photo == null ? null : NetworkImage(provider.photo!)),
        SizedBox(width: 15.w),
        providerData(context),
        const Spacer(),
        moneyText(context,
            "${provider.budget!.split(".")[0]} ${KString.confirmAppointmentPriceEGP}"),
      ],
    );
  }

  Column providerData(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        providerName(context),
        SizedBox(height: 5.h),
        providerMajor(context),
        SizedBox(height: 5.h),
        waitingTime(context),
      ],
    );
  }

  SizedBox providerName(BuildContext context) {
    return SizedBox(
      width: 130.w,
      child: Text(
        provider.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: 18.sp,
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  Row providerMajor(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          provider.specialist ?? "",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 14.sp,
                color: KColors.greyColorWithNotOpacityThink,
              ),
        ),
        SizedBox(width: 10.w),
        Text(
          provider.averageRating == null
              ? "0"
              : provider.averageRating.toStringAsFixed(1),
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 12.sp,
                color: KColors.greenColor,
              ),
        ),
        Icon(
          Icons.star,
          color: KColors.greenColor,
          size: 12.r,
        ),
      ],
    );
  }

  Row waitingTime(BuildContext context) {
    ///
    return Row(
      children: [
        Icon(
          Icons.access_time_filled_outlined,
          color: KConstant.getColorOfWaitingTime(25),
          size: 14.r,
        ),
        SizedBox(width: KSize.screenWidth * .77 * .018),
        Text(
          " 25 min",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 10.sp,
                color: KConstant.getColorOfWaitingTime(25),
              ),
        ),
      ],
    );
  }

  SizedBox moneyText(BuildContext context, String text) {
    return SizedBox(
      width: 56.w,
      child: MediaQuery.of(context).size.width > 435
          ? moneyPoundTextWidget(text, context)
          : FittedBox(
              child: moneyPoundTextWidget(text, context),
            ),
    );
  }

  RichText moneyPoundTextWidget(String text, BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: text,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  color: KColors.blackColorWithNotOpacity,
                  fontSize: 16.sp,
                ),
          ),
          TextSpan(
            text: KString.providersTextFee,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: KColors.greyColorWithNotOpacityThink,
                  fontSize: 14.sp,
                ),
          ),
        ],
      ),
      textAlign: TextAlign.end,
      overflow: TextOverflow.ellipsis,
      maxLines: 2,
    );
  }

  Widget dateAndTimeWidget(context, bool isDate) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: KColors.popularTimeColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isDate
                ? Icons.calendar_month_rounded
                : Icons.access_time_filled_outlined,
            size: 12.r,
            color: KColors.greyColorWithNotOpacityThink,
          ),
          SizedBox(width: 10.w),
          Text(
            ///
            isDate ? "20 Dec 2022" : "12pm-5pm",
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: KColors.greyColorWithNotOpacityThink,
                  fontSize: 10.sp,
                ),
          ),
        ],
      ),
    );
  }
}
