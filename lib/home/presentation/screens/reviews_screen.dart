import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                KString.allReviewsText,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 24,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
             const SizedBox(
                height: 20,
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
                          height: 15,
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
                height: 30,
              ),
              ButtonHome(
                state: "",
                child: Text(KString.allReviewsButtonAgoText),
                onPressed: () {
                  KConstant.navigateToNextScreen(
                      context, WriteReviewScreen());
                },
              ),
              SizedBox(
                height: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReview(BuildContext context, int index) {
    return Container(
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: KColors.greyOfWhite,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.greenAccent,
                  radius: 25,
                ),
                SizedBox(
                  width: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 130,
                      child: Text(
                        HomeCubit.get(context)
                            .providerDetails
                            .review[index]
                            .user
                            .name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                              fontSize: 14,
                              color: KColors.forgetPasswordColor,
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "${HomeCubit.get(context).getDaysLeft(index)}",
                      style: Theme.of(context).textTheme.headline1!.copyWith(
                            fontSize: 10,
                            color: KColors.greyColorWithNotOpacityThink,
                          ),
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  alignment: Alignment.center,
                  height: 25,
                  width: 50,
                  decoration: BoxDecoration(
                    color: KColors.rateColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "${HomeCubit.get(context)
                      .providerDetails
                      .review[index]
                      .rate
                      .toDouble()
                      .toString()}",
                        style: Theme.of(context).textTheme.subtitle2!.copyWith(
                              fontSize: 10,
                              color: KColors.greenColor,
                            ),
                      ),
                      Icon(
                        Icons.star,
                        color: KColors.greenColor,
                        size: 15,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              HomeCubit.get(context).providerDetails.review[index].review,
              style: Theme.of(context).textTheme.headline1!.copyWith(
                    height: 1.4,
                    fontSize: 12,
                    color: KColors.greyColorWithNotOpacityThink,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
