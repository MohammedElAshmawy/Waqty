import 'package:flutter/material.dart';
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
        padding: EdgeInsets.symmetric(
          horizontal: KSize.getProportionateScreenWidth(18),
          vertical: KSize.getProportionateScreenWidth(18),
        ),
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            providerDataAndMoneyWidget(context),
            SizedBox(
              height: KSize.getProportionateScreenWidth(35),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                dateAndTimeWidget(context, "20 Dec 2022", true),
                dateAndTimeWidget(context, "12pm-5pm", false),
              ],
            ),
            SizedBox(
              height: KSize.getProportionateScreenWidth(15),
            ),
            // Text("hello Fake Text Message is a tool to create a Fake Text Conversation and a Fake iMessage."),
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
            radius: KSize.screenWidth > 400
                ? 25
                : KSize.screenWidth > 350
                    ? 23
                    : 17,
            backgroundImage:
                provider.photo == null ? null : NetworkImage(provider.photo!)),
        SizedBox(width: KSize.screenWidth*.77 * .07),
        providerData(context),
        const Spacer(),
        moneyText(context, "${provider.budget!.split(".")[0]}EGP"),
      ],
    );
  }

  Column providerData( BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        providerName(context),
        SizedBox(height: KSize.getProportionateScreenHeight(5)),
        providerMajor(context),
        SizedBox(height: KSize.getProportionateScreenHeight(5)),
        waitingTime( context),
      ],
    );
  }

  SizedBox providerName( BuildContext context) {
    return SizedBox(
      width: KSize.screenWidth*.77 * .47,
      child: Text(
        provider.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize:
                  KSize.screenWidth > 400 ? 17 : KSize.getProportionateScreenWidth(17),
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
          maxLines: 1,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize:
                  KSize.screenWidth > 400 ? 17 : KSize.screenWidth*.77 * .054,
              color: KColors.writeReviewColor),
        ),
        SizedBox(
          width: KSize.screenWidth*.77 * .05,
        ),
        Text(
          provider.averageRating == null
              ? "0"
              : provider.averageRating.toStringAsFixed(1),
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize:
                    KSize.screenWidth > 400 ? 15 : KSize.screenWidth*.77 * .043,
                color: KColors.greenColor,
              ),
        ),
        Icon(
          Icons.star,
          color: KColors.greenColor,
          size: KSize.screenWidth > 400 ? 15 : 10,
        ),
      ],
    );
  }

  Row waitingTime(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(
          Icons.access_time_filled_outlined,

          ///
          color: KConstant.getColorOfWaitingTime(25),
          size: KSize.screenWidth > 400 ? 25 : 20,
        ),
        SizedBox(width: KSize.screenWidth*.77 * .018),
        Text(
          " 25 min",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize:
                    KSize.screenWidth > 400 ? 17 : KSize.screenWidth*.77 * .036,

                ///
                color: KConstant.getColorOfWaitingTime(25),
              ),
        ),
      ],
    );
  }

  Widget dateAndTimeWidget(context, String text, bool isDate) {
    return Container(
      height:
          KSize.screenWidth > 400 ? 40 : KSize.getProportionateScreenWidth(40),
      width: KSize.screenWidth*.36,
      decoration: BoxDecoration(
        color: KColors.popularTimeColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isDate
                ? Icons.calendar_month_rounded
                : Icons.access_time_filled_outlined,
            size: KSize.screenWidth > 400 ? 20 : KSize.screenWidth*.77 * .068,
            color: KColors.greyColorWithNotOpacityThink,
          ),
          SizedBox(width: KSize.screenWidth*.77 * .025),
          SizedBox(
            width: KSize.screenWidth*.77 * .47 * .5,
            child: FittedBox(
              child: Text(
                text,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: KColors.greyColorWithNotOpacityThink,
                      fontSize: KSize.screenWidth > 400
                          ? 10
                          : KSize.screenWidth*.77* .036,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  SizedBox moneyText(BuildContext context, String text) {
    return SizedBox(
      width: KSize.screenWidth*.77 * .2,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: text,
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    color: KColors.greyColorWithNotOpacityThink,
                    fontSize: KSize.screenWidth > 400
                        ? 15
                        : KSize.screenWidth*.77 * .05,
                  ),
            ),
            TextSpan(
              text: KString.providersTextFee,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: KColors.greyColorWithNotOpacityThink,
                    fontSize: KSize.screenWidth > 400
                        ? 13
                        : KSize.screenWidth*.77 * .043,
                  ),
            ),
          ],
        ),
        textAlign: TextAlign.end,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
      ),
    );
  }
}
