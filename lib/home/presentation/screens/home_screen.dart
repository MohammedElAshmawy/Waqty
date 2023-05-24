import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/category.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/providers_screen.dart';
import 'package:wqty/home/presentation/screens/search_screen.dart';
import 'package:wqty/home/presentation/screens/sub_category_screen.dart';
import 'package:wqty/home/presentation/widgets/search_by_name.dart';

class HomeBodyScreen extends StatelessWidget {
  const HomeBodyScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          welcomeText(context),
          SizedBox(height: KSize.getProportionateScreenHeight(10)),
          howAreYouText(context),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          buildSearchWidget(context),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          categoriesText(context),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          buildCategories(context),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          ///.............................///...............///
          Row(
            children: [
              Text(
                KString.homeComingAppointmentText,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 15,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              const Spacer(),
              InkWell(
                onTap: () {},
                child: Text(
                  KString.homeSeeAllText,
                  style: Theme.of(context).textTheme.headline1!.copyWith(
                        fontSize: 12,
                        color: KColors.blackColorWithNotOpacity,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          buildUpComingAppointment(),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/popular_image.png',
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                KString.homePopularText,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 15,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              const Spacer(),
              InkWell(
                onTap: () {},
                child: Text(
                  KString.homeSeeAllText,
                  style: Theme.of(context).textTheme.headline1!.copyWith(
                        fontSize: 12,
                        color: KColors.blackColorWithNotOpacity,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 15,
          ),
          Container(
            height:250,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: 160,
                    child: ListView.separated(
                      scrollDirection:Axis.horizontal,
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          width: 10,
                        );
                      },
                      itemBuilder: (context, index) {
                        return buildPopular();
                      },
                      itemCount: 5,
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    height: 160,
                    child: ListView.separated(
                        scrollDirection:Axis.horizontal,
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          width: 10,
                        );
                      },
                      itemBuilder: (context, index) {
                        return buildPopular();
                      },
                      itemCount: 5,
                    ),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    height: 160,
                    child: ListView.separated(
                      scrollDirection:Axis.horizontal,
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          width: 10,
                        );
                      },
                      itemBuilder: (context, index) {
                        return buildPopular();
                      },
                      itemCount: 5,
                    ),
                  ),
                  SizedBox(height: 15,),

                ],
              ),
            ),
          ),
         SizedBox(height: 20,),
        ],
      ),
    );
  }



  Text welcomeText(BuildContext context) {
    return Text(
      KString.homeNameText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 15
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(15)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
            color: KColors.greyColorWithNotOpacityThink,
          ),
    );
  }

  Text howAreYouText(BuildContext context) {
    return Text(
      KString.homeText1,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 25
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(25)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .05,
            color: KColors.babyDarkColor,
          ),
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

  Text categoriesText(BuildContext context) {
    return Text(
      KString.homeCategoriesText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 15
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(15)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .03,
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }
  BlocConsumer<HomeCubit, HomeState> buildCategories(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetCategoriesLoadingState ||
            current is OnGetCategoriesErrorState ||
            current is OnGetCategoriesSuccessState ||
            current is OnCatchErrorHomeState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) {
        if (state is OnCatchErrorHomeState) {
          // KConstant.navigateToNextScreen(context, const ErrorScreen());
        }
      },
      builder: (context, state) {
        if (state is OnGetCategoriesLoadingState) {
          return Center(
              child: CircularProgressIndicator(
            color: KColors.blackColor,
          ));
        } else if (state is OnGetCategoriesErrorState) {
          return const Text("No Categories Yet! You must be login ");
        } else if (HomeCubit.get(context).allCategories.isEmpty) {
          return const Text("No Categories Yet");
        } else {

          return SizedBox(
            height: KSize.getProportionateScreenWidth(105),
            child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(
                    width: KSize.getProportionateScreenWidth(20),
                  );
                },
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: HomeCubit.get(context).allCategories.length,
                itemBuilder: (context, index) {
                  return buildCategory(
                      HomeCubit.get(context).allCategories[index], context);
                }),
          );
        }
      },
    );
  }
  Widget buildCategory(Category category, context) {
    return InkWell(
      onTap: () async {
        if (category.categoryCounts == 0) {
          HomeCubit.get(context).getProviders(category.id);
          KConstant.navigateToNextScreen(
              context,
              ProvidersScreen(
                majorName: category.title,
              ));
        } else {
          HomeCubit.get(context).getSubCategories(category.id);
          KConstant.navigateToNextScreen(context, const SubCategoriesScreen());
        }
      },
      child: Container(
        width: KSize.getProportionateScreenWidth(105),
        height: KSize.getProportionateScreenWidth(105),
        decoration: BoxDecoration(
          color: KColors.categoriesColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CachedNetworkImage(
                  imageUrl:category.image,
                  placeholder: (context, url) => CircularProgressIndicator(
                    color: KColors.blackColor,
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
                Text(
                  category.title,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: constraints.minHeight / 7,
                        color: KColors.blackColorWithNotOpacity,
                      ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
///done ///
  Widget buildUpComingAppointment() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: KColors.blackColorWithNotOpacity,
        borderRadius: BorderRadius.circular(20),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints){
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: constraints.maxHeight*.7,
                width: 60,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                    color: KColors.greenColor,
                    borderRadius: BorderRadius.circular(8)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "Monday",
                      style:
                          Theme.of(context).textTheme.displayMedium!.copyWith(
                                fontSize: 10,
                            color: KColors.blackColorWithNotOpacity,
                              ),
                    ),
                    Text(
                      "16",
                      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                        fontSize: 16,
                        color: KColors.blackColorWithNotOpacity,
                      ),
                    ),
                    Text(
                      "Dec",
                      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                        fontSize: 12,
                        color: KColors.blackColorWithNotOpacity,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 130,
                color: Colors.transparent,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      "Dr.Mohammed ",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                        fontSize: 18,
                        color: KColors.whiteColor,
                      ),
                    ),
                    SizedBox(
                      height: constraints.minHeight*.025,
                    ),
                     Text(
                      "Dental Specialist",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: 10,
                        color: KColors.whiteThinkColor,
                      ),
                    ),
                     SizedBox(
                      height: constraints.minHeight*.08,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                       const Icon(
                          Icons.access_time,
                          color: Colors.white,
                          size: 15,
                        ),
                        SizedBox(width: KSize.getProportionateScreenWidth(5),),
                        SizedBox(
                          width: 110,
                          child: Text(
                            "11:00-12:00 PM",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                              fontSize: 10,
                              color: KColors.whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                ///
                radius: constraints.minHeight*.3,
                backgroundColor: KColors.greenColor,
              ),
            ],
          );
        },
      ),
    );
  }
///


  Widget buildPopular() {
    return Container(
      height: 160,
      width: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: HexColor("F5F1FE"),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.greenAccent,
                  radius: 25,
                ),
                const SizedBox(
                  width: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Dr.Peter",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Physiatrist\t\t\t\t\t\t"),
                        Text(
                          " 4.0",
                          style: TextStyle(color: Colors.greenAccent),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.greenAccent,
                          size: 10,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const Text("Date & Time"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  width: 130,
                  decoration: BoxDecoration(
                    color: HexColor("FAFAFF"),
                    borderRadius: BorderRadius.circular(6),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 20,
                        color: HexColor("62627B"),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      const Text("20 Dec 2022"),
                    ],
                  ),
                ),
                // SizedBox(width: 10,),
                Container(
                  height: 45,
                  width: 110,
                  decoration: BoxDecoration(
                    color: HexColor("FAFAFF"),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  // color: HexColor("FAFAFF"),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time_filled_outlined,
                        size: 20,
                        color: HexColor("62627B"),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      const Text("12pm-5pm"),
                    ],
                  ),
                ),
                // Container(
                //   width: 40,
                //   color: Colors.grey,
                //   child: Row(
                //     children: [
                //       Icon(Icons.calendar_month_outlined),
                //       Text("20 Dec 2022"),
                //     ],
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
