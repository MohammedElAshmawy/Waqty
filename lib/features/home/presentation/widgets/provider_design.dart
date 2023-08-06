import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/screens/provider_details_screen.dart';

class ProviderDesign extends StatelessWidget {
  final NetworkInfo networkInfo;
  final Provider provider;

   ProviderDesign({required this.provider, super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (await networkInfo.isOnline == false &&
            CacheHelper.getStringDataFromShared(AppStrings.saveGetProviderDetailsToShared(provider.id)) == null)
        {
          if(context.mounted) {
            KConstant.errorAlertDialog(context, ImageAsset.networkErrorImage,
                AppStrings.netWorkErrorText, null);
          }else{
            return;
          }
        } else {
          if (context.mounted) {
            HomeCubit.get(context).getProviderDetails(provider.id);
            KConstant.navigateToNextScreen(
                context,  ProviderDetailsScreen());
          } else {
            return;
          }
        }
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
                SizedBox(width: 20.w),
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
        ClipOval(
          child: CachedNetworkImage(
            width: 50.r,
            height: 50.r,
            fit: BoxFit.fill,
            imageUrl:
            provider.photo!,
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

        SizedBox(width: 15.w),
        providerData(context),
        const Spacer(),
        moneyText(context,
            "${provider.budget!.split(".")[0]} ${AppStrings.confirmAppointmentPriceEGP}"),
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
              color: KColors.blackColorMediumSize,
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
    return Row(
      children: [
        Icon(
          Icons.access_time_filled_outlined,
          color: KConstant.getColorOfWaitingTime(provider.clientTime??0),
          size: 14.r,
        ),
        SizedBox(width: 8.w),
        Text(
          provider.clientTime == null
              ? "0 ${AppStrings.providerWaitingMin}"
              : "${provider.clientTime} ${AppStrings.providerWaitingMin}",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: 10.sp,
                color: KConstant.getColorOfWaitingTime(provider.clientTime??0),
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
                  color: KColors.blackColorMediumSize,
                  fontSize: 16.sp,
                ),
          ),
          TextSpan(
            text: AppStrings.providersTextFee,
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
        color: KColors.whiteColorWithOpacity,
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
            ///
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
