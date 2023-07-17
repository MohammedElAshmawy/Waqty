import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/screens/provider_details_screen.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/provider.dart';

class ProviderSearched extends StatelessWidget {
  final Provider item;
  const ProviderSearched(
      this.item,
      {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()  {
        if(MyConnectivity.isOnline()){
          HomeCubit.get(context).getProviderDetails(item.id);
          KConstant.navigateToNextScreen(
              context,
              const ProviderDetailsScreen());
        }else{
          KConstant.toast(AppStrings.errorToast);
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
        CircleAvatar(
            backgroundColor: Colors.grey[300],
            radius: 25.r,
            backgroundImage:
            item.photo== null ? null : NetworkImage(item.photo!)),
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
          width: MediaQuery.of(context).size.width*.4,
          child: Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontSize: 17.sp,
                  color: KColors.blackColorWithNotOpacity,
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
              color: KColors.greyColorWithNotOpacityThink,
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
            color: KColors.blackColorWithNotOpacity,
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
            color: KColors.greyColorWithNotOpacityThink,
          ),
      moreStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 12.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
      lessStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 12.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }
}
