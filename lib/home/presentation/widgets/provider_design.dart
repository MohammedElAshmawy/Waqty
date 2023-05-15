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
  const ProviderDesign({required this.provider,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        HomeCubit.get(context).getProviderDetails(provider.id);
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
         CircleAvatar(
          backgroundColor: Colors.grey[300],
          radius: KSize.screenWidth>400?25:KSize.screenWidth>350?23:17,
          backgroundImage: NetworkImage(provider.photo)
        ),
        SizedBox(width: constraints.minWidth * .07),
        providerData(constraints, context),
        const Spacer(),
        moneyText(context,"${provider.budget.split(".")[0]}EGP" , constraints),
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
        provider.name,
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
          provider.specialist??"",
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
          provider.averageRating == null
              ? "0"
              : provider.averageRating.toString(),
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

  SizedBox moneyText(
      BuildContext context, String text, BoxConstraints constraints) {
    return SizedBox(
      width: constraints.minWidth * .2,
      child: RichText(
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
          overflow:TextOverflow.ellipsis,
        maxLines: 2,
      ),
    );
  }

}
