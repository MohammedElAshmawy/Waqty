import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';

class Review extends StatelessWidget {
  const Review({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                        "h1",
                        // HomeCubit.get(context)
                        //     .providerDetails
                        //     .review[index]
                        //     .user
                        //     .name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          fontSize: 14,
                          color: KColors.babyDarkColor,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "hh1",
                      // "${HomeCubit.get(context).getDaysLeft(index)}",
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
                        "hhh1",
                        // "${HomeCubit.get(context)
                        //     .providerDetails
                        //     .review[index]
                        //     .rate
                        //     .toDouble()
                        //     .toString()}",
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
              "hhhh1",
              // HomeCubit.get(context).providerDetails.review[index].review,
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
