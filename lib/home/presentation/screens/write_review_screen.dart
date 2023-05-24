import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class WriteReviewScreen extends StatelessWidget {
  const WriteReviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KColors.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              providerImageWidget(context),
              SizedBox(height: KSize.getProportionateScreenHeight(5)),
              providerNameWidget(context),
              SizedBox(height: KSize.getProportionateScreenHeight(5)),
              providerMajorWidget(context),
              SizedBox(height: KSize.getProportionateScreenHeight(10)),
              writeReviewWidget(context),
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              recommendedTextWidget(context),
              SizedBox(height: KSize.getProportionateScreenHeight(10)),
              recommendedYesORNoWidget(context),
              SizedBox(
                height: KSize.getProportionateScreenHeight(20),
              ),
              rateTextWidget(context),
              SizedBox(
                height: KSize.getProportionateScreenHeight(20),
              ),
              Center(
                child: rating(context),
              ),
              SizedBox(
                height: KSize.getProportionateScreenHeight(20),
              ),
              addReviewButtonWidget(),
              SizedBox(
                height: KSize.getProportionateScreenHeight(10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> addReviewButtonWidget() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnAddReviewLoadingState ||
            current is OnAddReviewErrorState ||
            current is OnAddReviewSuccessState ) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
                if(state is OnAddReviewSuccessState){
                   HomeCubit.get(context).getProviderDetails(HomeCubit.get(context).providerDetails.id);
                  Navigator.of(context).pop();
                }
              },
              builder: (context, state) {
                return ButtonHome(
                    state: state is OnAddReviewLoadingState
                        ? "OnLoadingState"
                        : "notOnLoadingState",
                    child: const Text(KString.writeReviewsButtonText),
                    onPressed: () async {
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
                        HomeCubit.get(context).addReview(HomeCubit.get(context).providerDetails.id);
                    });
              },
            );
  }

  Text rateTextWidget(BuildContext context) {
    return Text(
      KString.writeReviewsRateText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 15
                : KSize.getProportionateScreenWidth(15),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Row recommendedYesORNoWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        recommendedOrNotWidget(context, true),
        SizedBox(
          width: KSize.getProportionateScreenWidth(40),
        ),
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
          SizedBox(
            width: KSize.getProportionateScreenWidth(5),
          ),
          yesOrNoTextWidget(isTrue, context),
        ],
      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> shapeOfYesOrNoWidget(bool isTrue) {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnChangeRecommendedYesOrNotState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          child: (isTrue && HomeCubit.get(context).recommendedOrNot == 1) ||
                  (!isTrue && HomeCubit.get(context).recommendedOrNot == 0)
              ? const Icon(
                  Icons.check_circle,
                  size: 30,
                  color: Colors.greenAccent,
                )
              : Icon(
                  Icons.circle_outlined,
                  size: 30,
                  color: Colors.grey.withOpacity(.5),
                ),
        );
      },
    );
  }

  Text yesOrNoTextWidget(bool isTrue, BuildContext context) {
    return Text(
      isTrue ? KString.writeReviewsYesText : KString.writeReviewsNoText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 14
                : KSize.getProportionateScreenWidth(14),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Text recommendedTextWidget(BuildContext context) {
    return Text(
      KString.writeReviewsRecommendText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 15
                : KSize.getProportionateScreenWidth(15),
            color: KColors.blackColorWithNotOpacity,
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

  Text providerMajorWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.specialist!,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 14
                : KSize.getProportionateScreenWidth(14),
            color: KColors.writeReviewColor,
          ),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.name,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 18
                : KSize.getProportionateScreenWidth(18),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  Container providerImageWidget(BuildContext context) {
    return Container(
      height: KSize.getProportionateScreenWidth(90),
      width: KSize.getProportionateScreenWidth(90),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.circle,
        image: HomeCubit.get(context).providerDetails.photo ==null ? null:DecorationImage(
          image: NetworkImage(
              HomeCubit.get(context).providerDetails.photo.toString()),
          fit: BoxFit.fitHeight,
        ),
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
      itemPadding: const EdgeInsets.symmetric(horizontal: 3.0),
      itemSize: KSize.getProportionateScreenWidth(40),
      itemBuilder: (context, _) => const Icon(
        Icons.star,
        color: Colors.amber,
      ),
      onRatingUpdate: (rating) {
        HomeCubit.get(context).changeRate(rating.toInt());
      },
    );
  }
}
