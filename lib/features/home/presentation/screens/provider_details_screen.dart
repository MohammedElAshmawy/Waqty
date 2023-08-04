
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:readmore/readmore.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/make_appointment_screen.dart';
import 'package:wqty/features/home/presentation/screens/reviews_screen.dart';
import 'package:wqty/features/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/features/home/presentation/widgets/button.dart';
import 'package:wqty/features/home/presentation/widgets/location_paint.dart';
import 'package:wqty/features/home/presentation/widgets/review_design.dart';

class ProviderDetailsScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

   ProviderDetailsScreen({super.key}) :networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      body: BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current){
          if(current is OnGetProviderDetailsLoadingState ||
              current is OnGetProviderDetailsErrorState ||
              current is OnGetProviderDetailsSuccessState ||
              current is OnGetProviderDetailsCatchErrorState
          ){
            return true;
          }else{
            return false;
          }
        },
        builder: (context, state) {
          if (state is OnGetProviderDetailsLoadingState) {
            return Center(
              child: CircularProgressIndicator(
                color: KColors.blackColorMediumSize,
              ),
            );
          }else  if (state is OnGetProviderDetailsErrorState || state is OnGetProviderDetailsCatchErrorState) {
            return Center(
              child: Icon(
                Icons.network_check_outlined,
                color: KColors.blackColorMediumSize,
              ),
            );
          }  else {
            var providerDetails = HomeCubit.get(context).providerDetails;
            return Stack(
              alignment: Alignment.topCenter,
              children: [
                CustomScrollView(
                  slivers: [
                    providerAppBarWidget(context),
                    providerDataWidget(providerDetails),
                  ],
                ),
                makeAppointmentButtonWidget(context),
              ],
            );
          }
        },
      ),
    );
  }
  SliverAppBar providerAppBarWidget(BuildContext context) {

    return SliverAppBar(
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      elevation: 0,
      pinned: true,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: KColors.blackColor,
          size: 18.r,
        ),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
      expandedHeight: 340.h,
      flexibleSpace: FlexibleSpaceBar(
        background:  CachedNetworkImage(
          fit: BoxFit.fill,
          imageUrl: HomeCubit.get(context).providerDetails.photo!,
          placeholder: (context, url) => Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorMediumSize,
            ),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),

      ),
    );
  }

  SliverList providerDataWidget(Provider providerDetails) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (BuildContext context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30.h),
                providerNameAndBudget(context, providerDetails),
                SizedBox(height: 10.h),
                majorText(providerDetails, context),
                SizedBox(height: 30.h),
                ratingAndClients(context, providerDetails),
                SizedBox(height: 30.h),
                aboutTextWidget(context),
                SizedBox(height: 20.h),
                readMoreTextWidget(providerDetails, context),
                SizedBox(height: 30.h),
                servicesTextWidget(context),
                SizedBox(height: 10.h),
                servicesDataWidget(providerDetails, context),
                SizedBox(height: 30.h),
                locationTextWidget(context),
                SizedBox(height: 20.h),
                locationOfProviderWidget(context,providerDetails),
                SizedBox(height: 30.h),
                reviewAndSeeAllWidget(context, providerDetails),
                SizedBox(height: 20.h),
                buildAllReviews(providerDetails, context),
                SizedBox(height: 150.h),
              ],
            ),
          );
        },
        childCount: 1,
      ),
    );
  }

  Row providerNameAndBudget(BuildContext context, Provider providerDetails) {
    return Row(
      children: [
        SizedBox(
          width: MediaQueryValues(context).width * .44,
          child: Text(
            providerDetails.name,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: 20.sp,
              color: KColors.blackColorMediumSize,
            ),
          ),
        ),
        const Spacer(),
        moneyText(context, "${providerDetails.budget!.split(".")[0]} ${AppStrings.confirmAppointmentPriceEGP}"),
      ],
    );
  }

  SizedBox moneyText(BuildContext context, String text) {
    return SizedBox(
      width: 56.w,
      child: MediaQueryValues(context).width > 500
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
              fontSize: 18.sp,
            ),
          ),
          TextSpan(
            text: AppStrings.providersTextFee,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: KColors.resentInColor,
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

  Text majorText(Provider providerDetails, BuildContext context) {
    return Text(
      providerDetails.specialist ?? "",
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 16.sp,
        color: KColors.resentInColor,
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

  SizedBox rateAndUsers(BuildContext context, bool isRate, Provider providerDetails) {
    return SizedBox(
      width: MediaQueryValues(context).width * .35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ratingIconWidget(isRate),
          SizedBox(width: 10.w,),
          rateTextAndClients(isRate, context, providerDetails),
        ],
      ),
    );
  }

  Container ratingIconWidget(bool isRate) {
    return Container(
      width: 35.r,
      height: 35.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(
        isRate ? Icons.star : Icons.people,
        color: isRate ? KColors.yellowColor : KColors.blueColor,
        size: 12.r,
      ),
    );
  }

  Column rateTextAndClients(bool isRate, BuildContext context, Provider providerDetails) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isRate ? AppStrings.providerDetailsRatingText : AppStrings.providerDetailsClientsText,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 10.sp,
            color: KColors.resentInColor,
          ),
        ),
        SizedBox(height: 5.h),
        Text(
          isRate
              ? "${providerDetails.averageRating == null ? 0.toString() :
          providerDetails.averageRating.toDouble().toStringAsFixed(1)} ${AppStrings.providerDetailsRating}"
              : "${providerDetails.appointmentsCount ?? 0} ${AppStrings.providerDetailsPlus}",
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 12.sp,
                color: KColors.blackColorMediumSize,
              ),
        ),
      ],
    );
  }


  Text aboutTextWidget(BuildContext context) {
    return Text(
      AppStrings.providerDetailsAbout,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 20.sp,
        color: KColors.blackColorMediumSize,
      ),
    );
  }

  ReadMoreText readMoreTextWidget(Provider providerDetails, BuildContext context) {
    return ReadMoreText(
      ///
      providerDetails.description ?? "",
      trimMode: TrimMode.Line,
      trimCollapsedText: AppStrings.providerDetailsReadMore,
      trimExpandedText: AppStrings.providerDetailsReadLess,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 14.sp,
            color: KColors.resentInColor,
          ),
      moreStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 14.sp,
            color: KColors.blackColorMediumSize,
            decoration: TextDecoration.underline,
          ),
      lessStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 14.sp,
            color: KColors.blackColorMediumSize,
            decoration: TextDecoration.underline,
          ),
    );
  }

  Text servicesTextWidget(BuildContext context) {
    return Text(
      AppStrings.providerDetailsServices,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 20.sp,
        color: KColors.blackColorMediumSize,
      ),
    );
  }
  
  Wrap servicesDataWidget(Provider providerDetails, BuildContext context) {
    return Wrap(
      spacing: 15.0,
      runSpacing: 20.0,
      children: providerDetails.services!
          .map((e) => chipService(context, e.title.toString()))
          .toList(),
    );
  }

  Chip chipService(BuildContext context, String text) {
    return Chip(
      labelPadding: EdgeInsets.symmetric(horizontal:5.w, vertical: 5.h),
      label: Text(
        text,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          color: KColors.blackColorMediumSize,
              fontSize: 14.sp,
            ),
      ),
      side: BorderSide(
        color: KColors.servicesBorderColor,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40.r),
      ),
      backgroundColor: KColors.servicesColor,
    );
  }

  Text locationTextWidget(BuildContext context) {
    return Text(
      AppStrings.providerDetailsLocation,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 20.sp,
        color: KColors.blackColorMediumSize,
      ),
    );
  }
  
  GestureDetector locationOfProviderWidget(BuildContext context,Provider providerDetails) {
    return GestureDetector(
      onTap: ()async {
        if(await networkInfo.isOnline ==true){
          if(providerDetails.longitude !=null && providerDetails.latitude !=null){
            KConstant.openGoogleMaps(double.parse(providerDetails.latitude!),
                double.parse(providerDetails.longitude!));
          }else{
            KConstant.toast(AppStrings.providerDetailsLocationError);
          }
        }else{
            if(context.mounted){
              KConstant.errorAlertDialog(context, ImageAsset.networkErrorImage,
                  AppStrings.netWorkErrorText, null);
            }else{
              return;
            }
            
        }
      },
      child: Container(
        height: 150.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
        ),
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: Image.asset(
                  ImageAsset.providerDetailsLocationImage,
                  fit: BoxFit.cover,
                ),
              ),
              locationImageShapeWidget(context,providerDetails),
            ],
          ),
        ),
      ),
    );
  }

  SizedBox locationImageShapeWidget(BuildContext context,Provider providerDetails) {
    return SizedBox(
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
                border: Border.all(
                  color: KColors.greenColor,
                  width: 2,
                ),
                shape: BoxShape.circle,
              ),
              child:  ClipOval(
                child: CachedNetworkImage(
                  fit: BoxFit.contain,
                  imageUrl: providerDetails.photo!,
                  placeholder: (context, url) => Center(
                    child: CircularProgressIndicator(
                      color: KColors.blackColorMediumSize,
                    ),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),

            ),
          ],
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

  Text reviewsTextWidget(BuildContext context) {
    return Text(
      AppStrings.providerDetailsReviews,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontSize: 20.sp,
        color: KColors.blackColorMediumSize,
      ),
    );
  }

  InkWell seeAllReviewsWidget(BuildContext context) {
    return InkWell(
      onTap: () {
        KConstant.navigateToNextScreen(context, const AllReviewsScreen());
      },
      child: Text(
        AppStrings.homeSeeAllText,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize:12.sp,
              color: KColors.blackColorMediumSize,
            ),
      ),
    );
  }




  Widget buildAllReviews(Provider providerDetails,context) {
    return providerDetails.reviews!.isEmpty
        ? noReviewsWidget(context)
        : reviewsWidget(providerDetails,context);
  }

  InkWell noReviewsWidget(context) {
    return InkWell(
        onTap: () {
          HomeCubit.get(context).clearReview();
          KConstant.navigateToNextScreen(
              context,  WriteReviewScreen());
        },
        child: Center(
            child: Text(
              AppStrings.providerDetailsNoReviews,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize:14.sp,
                color: KColors.blackColorMediumSize,
              ),
            ),));
  }

  SizedBox reviewsWidget(Provider providerDetails, context) {
    return SizedBox(
      height: MediaQueryValues(context).width < 80
          ? 60.h
          : MediaQueryValues(context).width < 150
              ? 70.h
              : MediaQueryValues(context).width < 200
                  ? 80.h
                  : MediaQueryValues(context).width < 250
                      ? 90.h
                      : MediaQueryValues(context).width < 310
                          ? 100.h
                          : 110.h,
      child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 20.w,
                );
              },
              itemBuilder: (context, index) {
                return ReviewDesign(
                  details: false,
                  review:
                  providerDetails.reviews![index],
                );
              },
              itemCount: providerDetails.reviews!.length,
            ),
    );
  }

  Align makeAppointmentButtonWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 30.h,left: 24.w,right: 24.w),
        child: ButtonHome(
          state: "",
          child: const Text(AppStrings.providerDetailsButtonText),
          onPressed: () async{
            if(await networkInfo.isOnline){
              if(context.mounted){
                HomeCubit.get(context).clearAppointmentData();
                HomeCubit.get(context).changeMonthOnSelectedDay(DateTime.now());
                HomeCubit.get(context).getSlotsAndTime(
                    "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
                KConstant.navigateToNextScreen(
                    context,  MakeAppointmentScreen(newAppointmentID: null,));
              }else{
                return;
              }
            }else{
              if(context.mounted){
                KConstant.errorAlertDialog(context, ImageAsset.networkErrorImage,
                    AppStrings.netWorkErrorText, null);
              }else{
                return;
              }
            }
          },
        ),
      ),
    );
  }

}

