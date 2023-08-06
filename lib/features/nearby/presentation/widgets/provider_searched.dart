import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/screens/provider_details_screen.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/provider.dart';

class ProviderSearched extends StatelessWidget {
  final NetworkInfo networkInfo;
  final Provider item;
   ProviderSearched(
      this.item,
      {super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async{
        if(await networkInfo.isOnline){
          if(context.mounted){
            HomeCubit.get(context).getProviderDetails(item.id);
            KConstant.navigateToNextScreen(
                context,
                ProviderDetailsScreen());
          }else{
            return;
          }
        }else{
          if(context.mounted){
            KConstant.errorAlertDialog(context,ImageAsset.networkErrorImage,AppStrings.netWorkErrorText,null);
          }else{
            return;
          }
        }
      },
      child:SingleChildScrollView(
        child: Container(
          width: 280.w,
          padding:EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: KColors.whiteColor,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: KColors.greyOfWhite,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              providerData(context),
              SizedBox(height: 10.h,),
              aboutText(context),
              buildReadMoreText(context),
            ],
          ),
        ),
      ),
    );
  }

  Row providerData(BuildContext context,) {
    return Row(
      children: [
        ///
        ClipOval(
          child: CachedNetworkImage(
            width: 50.r,
            height: 50.r,
            fit: BoxFit.fill,
            imageUrl:
            item.photo!,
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
         SizedBox(
          width: 15.w,
        ),
        providerInformation(context),
      ],
    );
  }

  Column providerInformation(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          width: MediaQueryValues(context).width*.4,
          child: Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontSize: 17.sp,
                  color: KColors.blackColorMediumSize,
                ),
          ),
        ),
        providerRateAndType(context),
      ],
    );
  }

  Row providerRateAndType(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          item.specialist,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 14.sp,
              color: KColors.resentInColor,
          ),
        ),
         SizedBox(
          width: 10.w,
        ),
        Text(
        item.rate ==null?"0":
          item.rate!.toStringAsFixed(1),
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

  Text aboutText(BuildContext context) {
    return Text(
      item.description != null ? AppStrings.providerDetailsAbout : "",
      style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 15.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  ReadMoreText buildReadMoreText(BuildContext context) {
    return ReadMoreText(
      item.description??"",
      trimLines: 2,
      trimMode: TrimMode.Line,
      trimCollapsedText: AppStrings.providerDetailsReadMore,
      trimExpandedText: AppStrings.providerDetailsReadLess,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 12.sp,
            color: KColors.resentInColor,
          ),
      moreStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 12.sp,
            color: KColors.blackColorMediumSize,
          ),
      lessStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 12.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }
}
