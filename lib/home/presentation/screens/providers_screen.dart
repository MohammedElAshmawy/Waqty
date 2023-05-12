import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/providers/provider_response.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';
import 'package:wqty/home/presentation/screens/search_screen.dart';
import 'package:wqty/home/presentation/widgets/search_by_name.dart';

class ProvidersScreen extends StatelessWidget {
  final String majorName;

  const ProvidersScreen({required this.majorName, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);

    return Scaffold(
      backgroundColor: KColors.backgroundColor,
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
        padding:  EdgeInsets.symmetric(horizontal: 24.0),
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
                    const SizedBox(
                      height: 20,
                    ),
                    buildSearchWidget(context),
                    const SizedBox(
                      height: 20,
                    ),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        separatorBuilder: (context, index) {
                          return const SizedBox(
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
          HomeCubit.get(context).getProviderDetails(id);
        KConstant.navigateToNextScreen(
            context,
            const ProviderDetailsScreen());
      },
      child: Container(
        height: 200,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const  CircleAvatar(
                      backgroundColor: Colors.greenAccent,
                      radius: 25,
                    ),
                    SizedBox(width: constraints.minWidth * .07),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr.Peter",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                            fontSize: KSize.screenWidth>400?18:constraints.minWidth*.064,
                            color: KColors.blackColorWithNotOpacity,
                          ),
                        ),
                        SizedBox(height: constraints.minHeight*.03),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Physiatrist",
                              maxLines: 1,
                              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                  fontSize: KSize.screenWidth>400?17:constraints.minWidth*.054,
                                  color:
                                  KColors.writeReviewColor),
                            ),
                            SizedBox(width: constraints.minWidth*.05,),
                            Text(
                              " 4.0",
                              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                                fontSize: KSize.screenWidth>400? 15: constraints.minWidth*.043,
                                color: KColors.greenColor,
                              ),
                            ),
                            Icon(
                              Icons.star,
                              color: KColors.greenColor,
                              size: KSize.screenWidth>400?15:10,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: constraints.minHeight*.03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.access_time_filled_outlined,
                              ///
                              color: KColors.yellowColor,
                              size: KSize.screenWidth>400?25:20,
                            ),
                            SizedBox(width: constraints.minWidth*.018),
                            Text(
                              " 25 min",
                              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                fontSize: KSize.screenWidth>400?17:constraints.minWidth*.036,
                                ///
                                color: KColors.yellowColor,
                              ),
                            ),

                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    moneyText(context,"150EGP",constraints),
                  ],
                ),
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

  Widget buildSearchWidget(context) {
    return GestureDetector(
      onTap: () {
        KConstant.navigateToNextScreen(context, const SearchScreen());
      },
      child: const SearchByNameOrCategory(
        isSearch: false,
        nameForName: true,

      ),
    );
  }

  Widget dateAndTimeWidget(context,String text,bool isDate ,BoxConstraints constraints){
    return Container(
      height: constraints.minHeight*.28,
      width: constraints.minWidth*.47,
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
          SizedBox(
            width: constraints.minWidth*.025
          ),
          Text(
            text,
            style:
            Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: KColors.greyColorWithNotOpacityThink,
              fontSize: KSize.screenWidth>400?10:constraints.minWidth*.036,
            ),
          ),
        ],
      ),
    );
  }



}
