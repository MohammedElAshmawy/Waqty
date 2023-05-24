import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/write_review_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';
import 'package:wqty/home/presentation/widgets/review_design.dart';

class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({Key? key}) : super(key: key);
///To Do blocConsumer
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: KColors.backgroundColor,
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
        padding: const EdgeInsets.only(bottom: 24.0),
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                  horizontal: KSize.getProportionateScreenWidth(24),
                  vertical: KSize.getProportionateScreenHeight(20)),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  allReviewMethod(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(20),
                  ),
                  reviewsWidget(context),
                  SizedBox(
                    height: KSize.getProportionateScreenHeight(30),
                  ),
                  // reviewButton(context),
                ],
              ),
            ),
            reviewButtonWidget(context),

          ],
        ),
      ),

    );
  }

  Align reviewButtonWidget(BuildContext context) {
    return Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: KSize.getProportionateScreenWidth(24)),
              child: ButtonHome(
                state: "",
                child: const Text(KString.allReviewsButtonAgoText),
                onPressed: () {
                  HomeCubit.get(context).clearReview();
                  KConstant.navigateToNextScreen(context, const WriteReviewScreen());

                },
              ),
            ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> reviewsWidget(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetProviderDetailsSuccessState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          separatorBuilder: (context, index) {
            return SizedBox(
              height: KSize.getProportionateScreenHeight(20),
            );
          },
          itemBuilder: (context, index) {
            return ReviewDesign(
                details: false,
                review: HomeCubit.get(context).providerDetails.reviews![index]);
          },
          itemCount: HomeCubit.get(context).providerDetails.reviews!.length,
        );
      },
    );
  }

  Text allReviewMethod(BuildContext context) {
    return Text(
      KString.allReviewsText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 400
                ? 24
                : KSize.getProportionateScreenWidth(24),
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

}
