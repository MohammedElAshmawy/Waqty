import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/providers/provider_response.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';

class ProvidersScreen extends StatelessWidget {
  final String majorName;

  const ProvidersScreen({required this.majorName, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon:const Icon(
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
        child: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {},
          builder: (context, state) {
            List<Provider> providers =
                HomeCubit.get(context).dataOfAllProviders;
            if (state is OnGetProvidersLoadingState) {
              return Center(
                  child: CircularProgressIndicator(
                color: KColors.blackColor,
              ));
            } else {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          KString.PopularImage,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          KString.homePopularText + majorName,
                          style:
                              Theme.of(context).textTheme.subtitle1!.copyWith(
                                    fontSize: 24,
                                    color: KColors.blackColorWithNotOpacity,
                                  ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        separatorBuilder: (context, index) {
                          return SizedBox(
                            height: 15,
                          );
                        },
                        itemBuilder: (context, index) {
                          ///
                          return buildPopular(context, providers[index].id);
                        },
                        itemCount: providers.length),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget buildPopular(context, int id) {
    return GestureDetector(
      onTap: () async {
        print(id);
          HomeCubit.get(context).getProviderDetails(id);
        KConstant.navigateToNextScreen(
            context,
            ProviderDetailsScreen());
      },
      child: Container(
        height: 170,
        decoration: BoxDecoration(
          color: KColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: KColors.greyOfWhite,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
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
                      Text(
                        "Dr.Peter",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.subtitle1!.copyWith(
                              fontSize: 18,
                              color: KColors.blackColorWithNotOpacity,
                            ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Physiatrist",
                            style: Theme.of(context)
                                .textTheme
                                .headline1!
                                .copyWith(
                                    fontSize: 14,
                                    color:
                                        KColors.greyColorWithNotOpacityThink),
                          ),
                          SizedBox(width: 20,),
                          Text(
                            " 4.0",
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
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                KString.providersDateAndTimeText,
                style: Theme.of(context).textTheme.subtitle2!.copyWith(
                      color: KColors.blackColorWithNotOpacity,
                      fontSize: 16,
                    ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 45,
                    width: 130,
                    decoration: BoxDecoration(
                      color: KColors.popularTimeColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_month_rounded,
                          size: 20,
                          color: KColors.greyColorWithNotOpacityThink,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "20 Dec 2022",
                          style:
                              Theme.of(context).textTheme.headline1!.copyWith(
                                    color: KColors.greyColorWithNotOpacityThink,
                                    fontSize: 10,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(width: 10,),
                  Container(
                    height: 45,
                    width: 130,
                    decoration: BoxDecoration(
                      color: KColors.popularTimeColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.access_time_filled_outlined,
                          size: 20,
                          color: KColors.greyColorWithNotOpacityThink,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "12pm-5pm",
                          style:
                              Theme.of(context).textTheme.headline1!.copyWith(
                                    color: KColors.greyColorWithNotOpacityThink,
                                    fontSize: 10,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
