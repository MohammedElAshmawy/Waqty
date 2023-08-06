import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/widgets/button.dart';
import 'package:wqty/features/home/presentation/widgets/empty_app_bar.dart';

class WriteReviewScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

  WriteReviewScreen({super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const EmptyAppBar(
        child: null,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 40.h),
                  providerImageWidget(context),
                  SizedBox(height: 12.h),
                  providerNameWidget(context),
                  SizedBox(height: 5.h),
                  providerMajorWidget(context),
                  SizedBox(height: 30.h),
                  writeReviewWidget(context),
                  SizedBox(height: 30.h),
                  recommendedTextWidget(context),
                  SizedBox(height: 20.h),
                  recommendedYesORNoWidget(context),
                  SizedBox(height: 30.h),
                  rateTextWidget(context),
                  SizedBox(height: 20.h),
                  Center(child: rating(context)),
                  SizedBox(height: 150.h),
                ],
              ),
            ),
            addReviewButtonWidget(),
          ],
        ),
      ),
    );
  }

  Widget providerImageWidget(BuildContext context) {
    return CircleAvatar(
      radius: 35.r,
      child: ClipOval(
        child: CachedNetworkImage(
          width: 70.r,
          height: 70.r,
          fit: BoxFit.fill,
          imageUrl: HomeCubit.get(context).providerDetails.photo.toString(),
          placeholder: (context, url) => Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorMediumSize,
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: KColors.whiteColor,
          ),
        ),
      ),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.name,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 18.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.specialist!,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 14.sp,
            color: KColors.resentInColor,
          ),
    );
  }

  TextFieldWidget writeReviewWidget(BuildContext context) {
    return TextFieldWidget(
      formKey: HomeCubit.get(context).writeReviewGlobalKey,
      controller: HomeCubit.get(context).writeReviewController,
      enumTextField: EnumTextField.writeReview,
      isCircularBoarder: true,
    );
  }

  Text recommendedTextWidget(BuildContext context) {
    return Text(
      AppStrings.writeReviewsRecommendText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 15.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Row recommendedYesORNoWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        recommendedOrNotWidget(context, true),
        SizedBox(width: 40.w),
        recommendedOrNotWidget(context, false),
      ],
    );
  }

  InkWell recommendedOrNotWidget(BuildContext context, bool isTrue) {
    return InkWell(
      onTap: () {
        isTrue
            ? HomeCubit.get(context).changeRecommendedYesOrNot(1)
            : HomeCubit.get(context).changeRecommendedYesOrNot(0);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          shapeOfYesOrNoWidget(isTrue),
          SizedBox(width: 10.w),
          yesOrNoTextWidget(isTrue, context),
        ],
      ),
    );
  }

  BlocBuilder shapeOfYesOrNoWidget(bool isTrue) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnChangeRecommendedYesOrNotState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        return Container(
          child: (isTrue && HomeCubit.get(context).recommendedOrNot == 1) ||
                  (!isTrue && HomeCubit.get(context).recommendedOrNot == 0)
              ? Icon(
                  Icons.check_circle,
                  size: 30.r,
                  color: KColors.greenColor,
                )
              : Icon(
                  Icons.circle_outlined,
                  size: 30.r,
                  color: KColors.greyOfWhite,
                ),
        );
      },
    );
  }

  Text yesOrNoTextWidget(bool isTrue, BuildContext context) {
    return Text(
      isTrue ? AppStrings.writeReviewsYesText : AppStrings.writeReviewsNoText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 14.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text rateTextWidget(BuildContext context) {
    return Text(
      AppStrings.writeReviewsRateText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 15.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Widget rating(context) {
    return RatingBar.builder(
      initialRating: 0,
      minRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: false,
      itemCount: 5,
      itemPadding: EdgeInsets.symmetric(horizontal: 5.0.w),
      itemSize: 40.r,
      itemBuilder: (context, _) => Icon(
        Icons.star,
        color: KColors.yellowColor,
      ),
      onRatingUpdate: (rating) {
        HomeCubit.get(context).changeRate(rating.toInt());
      },
    );
  }

  BlocConsumer<HomeCubit, HomeState> addReviewButtonWidget() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnAddReviewLoadingState ||
            current is OnAddReviewErrorState ||
            current is OnAddReviewSuccessState ||
            current is OnAddReviewCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnAddReviewSuccessState) {
          HomeCubit.get(context)
              .getProviderDetails(HomeCubit.get(context).providerDetails.id);
          Navigator.of(context).pop();
        }
       else if (state is OnAddReviewCatchErrorState ||
            state is OnAddReviewErrorState) {
          KConstant.errorAlertDialog(context,ImageAsset.errorImage,AppStrings.error404Text,null);
        }
      },
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 30.h),
            child: ButtonHome(
                state: state is OnAddReviewLoadingState
                    ? AppStrings.onLoadingState
                    : AppStrings.notOnLoadingState,
                child: const Text(AppStrings.writeReviewsButtonText),
                onPressed: () async {
                  if (await networkInfo.isOnline) {
                    if (context.mounted) {
                      if (!HomeCubit.get(context)
                          .writeReviewGlobalKey
                          .currentState!
                          .validate()) {
                        return;
                      }
                      FocusScope.of(context).unfocus();
                      HomeCubit.get(context)
                          .writeReviewGlobalKey
                          .currentState!
                          .save;
                      HomeCubit.get(context)
                          .addReview(HomeCubit.get(context).providerDetails.id);
                    } else {
                      return;
                    }
                  } else {
                    if (context.mounted) {
                      KConstant.errorAlertDialog(
                          context,
                          ImageAsset.networkErrorImage,
                          AppStrings.netWorkErrorText,
                          null);
                    } else {
                      return;
                    }
                  }
                }),
          ),
        );
      },
    );
  }
}
