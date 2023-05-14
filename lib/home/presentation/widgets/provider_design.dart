import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';

class ProviderDesign extends StatelessWidget {
  final int id;
  const ProviderDesign({required this.id,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        HomeCubit.get(context).getProviderDetails(id);
        KConstant.navigateToNextScreen(
            context,
            const ProviderDetailsScreen());
      },
      child: Container(
        height: KSize.getProportionateScreenHeight(230),
        padding:  EdgeInsets.symmetric(horizontal: KSize.getProportionateScreenWidth(18), vertical: KSize.getProportionateScreenWidth(16),),
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints){
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                providerDataAndMoneyWidget(constraints, context),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    dateAndTimeWidget(context,"20 Dec 2022",true,constraints),
                    dateAndTimeWidget(context,"12pm-5pm",false,constraints),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Row providerDataAndMoneyWidget(
      BoxConstraints constraints, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          backgroundColor: Colors.greenAccent,
          radius: 25,
        ),
        SizedBox(width: constraints.minWidth * .07),
        providerData(constraints, context),
        const Spacer(),
        moneyText(context, "150EGP", constraints),
      ],
    );
  }

  Column providerData(BoxConstraints constraints, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        providerName(constraints, context),
        SizedBox(height: constraints.minHeight * .03),
        providerMajor(context, constraints),
        SizedBox(height: constraints.minHeight * .03),
        waitingTime(constraints, context),
      ],
    );
  }

  SizedBox providerName(BoxConstraints constraints, BuildContext context) {
    return SizedBox(
      width: constraints.minWidth * .47,
      child: Text(
        "Dr.Peter",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize:
                  KSize.screenWidth > 400 ? 18 : constraints.minWidth * .064,
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  Row providerMajor(BuildContext context, BoxConstraints constraints) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Physiatrist",
          maxLines: 1,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize:
                  KSize.screenWidth > 400 ? 17 : constraints.minWidth * .054,
              color: KColors.writeReviewColor),
        ),
        SizedBox(
          width: constraints.minWidth * .05,
        ),
        Text(
          " 4.0",
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize:
                    KSize.screenWidth > 400 ? 15 : constraints.minWidth * .043,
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

  Row waitingTime(BoxConstraints constraints, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(
          Icons.access_time_filled_outlined,
          ///
          color: KConstant.getColorOfWaitingTime(25),
          size: KSize.screenWidth > 400 ? 25 : 20,
        ),
        SizedBox(width: constraints.minWidth * .018),
        Text(
          " 25 min",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize:
                    KSize.screenWidth > 400 ? 17 : constraints.minWidth * .036,
            ///
            color: KConstant.getColorOfWaitingTime(25),
              ),
        ),
      ],
    );
  }

  Widget dateAndTimeWidget(
      context, String text, bool isDate, BoxConstraints constraints) {
    return Container(
      height: constraints.minHeight * .28,
      width: constraints.minWidth * .47,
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
            size: KSize.screenWidth > 400 ? 20 : constraints.minWidth * .068,
            color: KColors.greyColorWithNotOpacityThink,
          ),
          SizedBox(width: constraints.minWidth * .025),
          SizedBox(
            width: constraints.minWidth * .47 * .5,
            child: FittedBox(
              child: Text(
                text,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: KColors.greyColorWithNotOpacityThink,
                      fontSize: KSize.screenWidth > 400
                          ? 10
                          : constraints.minWidth * .036,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  RichText moneyText(
      BuildContext context, String text, BoxConstraints constraints) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: text,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize:
              KSize.screenWidth > 400 ? 15 : constraints.minWidth * .05,
            ),
          ),
          TextSpan(
            text: KString.providersTextFee,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize: KSize.screenWidth > 400
                  ? 13
                  : constraints.minWidth * .043,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.end,
    );
  }

}
