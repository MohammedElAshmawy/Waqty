import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';
import 'package:wqty/nearby/domain/entities/search_Location/search_Location_response.dart';

class ProviderSearched extends StatelessWidget {
  final SearchLocationProvider item;
  const ProviderSearched(
      this.item,
      {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()  {
        HomeCubit.get(context).getProviderDetails(item.id);
        KConstant.navigateToNextScreen(
            context,
            ProviderDetailsScreen());
      },
      child:SingleChildScrollView(
        child: Container(
          width: 300,
          decoration: BoxDecoration(
            color: KColors.whiteColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: KColors.greyOfWhite,
            ),
          ),
          child: Padding(
            padding:const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                providerData(context),
                aboutText(context),
                buildReadMoreText(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row providerData(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          backgroundColor: Colors.greenAccent,
          radius: 25,
        ),
        const SizedBox(
          width: 20,
        ),
        providerInformation(context),
      ],
    );
  }

  Column providerInformation(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.subtitle1!.copyWith(
                fontSize: 18,
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
        const SizedBox(
          height: 5,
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
          style: Theme.of(context).textTheme.headline1!.copyWith(
              fontSize: 14, color: KColors.greyColorWithNotOpacityThink),
        ),
        const SizedBox(
          width: 20,
        ),
        Text(
          "${item.rate}",
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 12,
                color: KColors.greenColor,
              ),
        ),
        Icon(
          Icons.star,
          color: KColors.greenColor,
          size: 10,
        ),
      ],
    );
  }

  Text aboutText(BuildContext context) {
    return Text(
      item.description !=null?"About":"",
      style: Theme.of(context).textTheme.subtitle2!.copyWith(
            color: KColors.blackColorWithNotOpacity,
            fontSize: 15,
          ),
    );
  }

  ReadMoreText buildReadMoreText(BuildContext context) {
    return ReadMoreText(
      item.description??"",
      trimLines: 2,
      trimMode: TrimMode.Line,
      trimCollapsedText: 'Read more',
      trimExpandedText: 'Read less',
      style: Theme.of(context).textTheme.headline1!.copyWith(
            fontSize: 12,
            color: KColors.greyColorWithNotOpacityThink,
          ),
      moreStyle: Theme.of(context).textTheme.subtitle2!.copyWith(
            fontSize: 12,
            color: KColors.blackColorWithNotOpacity,
          ),
      lessStyle: Theme.of(context).textTheme.subtitle2!.copyWith(
            fontSize: 12,
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }
}
