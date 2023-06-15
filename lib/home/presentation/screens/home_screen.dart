import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:wqty/core/services/location.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/Last_appointment/appointment.dart';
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
          upComingAppointmentTextWidget(context),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),
          InkWell(
              onTap:(){
                ///
                KConstant.getLocationFromCoordinates(30.7265197,30.6502361);
                print(KString.homeNameLocation);
                // KConstant.printLocationStatus();
                // YourLocation.getLocation();
              },
              child: buildUpComingAppointment()),
          SizedBox(height: KSize.getProportionateScreenHeight(20)),

          /// ///.............................///...............///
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

  Row upComingAppointmentTextWidget(BuildContext context) {
    return Row(
      children: [
        Text(
          KString.homeComingAppointmentText,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: KSize.screenWidth > 400
                    ? 15
                    : KSize.getProportionateScreenWidth(15),
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
        const Spacer(),
        InkWell(
          onTap: () {},
          child: Text(
            KString.homeSeeAllText,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: KSize.screenWidth > 400
                      ? 12
                      : KSize.getProportionateScreenWidth(12),
                  color: KColors.blackColorWithNotOpacity,
                ),
          ),
        ),
      ],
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
        HomeCubit.get(context).clearSearchBar();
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
                SizedBox(
                  height: constraints.minHeight *.7,
                  child: CachedNetworkImage(
                    imageUrl:category.image,
                    placeholder: (context, url) => CircularProgressIndicator(
                      color: KColors.blackColor,
                    ),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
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


  Widget buildUpComingAppointment() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current){
        if(current is OnGetLastAppointmentLoadingState ||
            current is OnGetLastAppointmentErrorState ||
            current is OnGetLastAppointmentSuccessState){
          return true;
        }else{
          return false;
        }
      },
      listener: (context, state) {},
      builder: (context, state) {
        return state is OnGetLastAppointmentLoadingState
            ? Center(
                child: CircularProgressIndicator(
                  color: KColors.blackColor,
                ),
              )
            : HomeCubit.get(context).lastAppointmentISEmpty == null
                ? Container()
                : Container(
                    height: KSize.screenWidth > 400 ? 120 : 100,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: KColors.blackColorWithNotOpacity,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: LayoutBuilder(
                      builder:
                          (BuildContext context, BoxConstraints constraints) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            dateWidget(constraints, context),
                            providerDataWidget(context, constraints),
                            providerImageWidget(context),
                          ],
                        );
                      },
                    ),
                  );
      },
    );
  }

  SizedBox providerImageWidget(BuildContext context) {
    return SizedBox(
      width: KSize.screenWidth > 400 ? 70 : KSize.screenWidth * .2,
      child: CircleAvatar(
        radius: KSize.screenWidth > 400
            ? 37
            : KSize.screenWidth > 300
                ? 35
                : 25,
        backgroundColor: KColors.greenColor,
        backgroundImage:
            HomeCubit.get(context).lastAppointmentData.provider.photo == null
                ? null
                : NetworkImage(
                    HomeCubit.get(context).lastAppointmentData.provider.photo!),
      ),
    );
  }

  Container providerDataWidget(
      BuildContext context, BoxConstraints constraints) {
    return Container(
      width: KSize.screenWidth * .35,
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          providerNameWidget(context),
          SizedBox(
            height: constraints.minHeight * .025,
          ),
          providerMajorWidget(context),
          SizedBox(
            height: constraints.minHeight * .08,
          ),
          providerTimeWidget(context),
        ],
      ),
    );
  }

  Row providerTimeWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Icon(
          Icons.access_time,
          color: Colors.white,
          size: 15,
        ),
        SizedBox(
          width: KSize.getProportionateScreenWidth(5),
        ),
        SizedBox(
          width: KSize.screenWidth * .25,
          child: Text(
            HomeCubit.get(context).lastAppointmentData.time,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: KSize.screenWidth > 300
                      ? 10
                      : KSize.getProportionateScreenWidth(10),
                  color: KColors.whiteColor,
                ),
          ),
        ),
      ],
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).lastAppointmentData.provider.specialist??"",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: KSize.screenWidth > 300
                ? 10
                : KSize.getProportionateScreenWidth(10),
            color: KColors.whiteThinkColor,
          ),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).lastAppointmentData.provider.name.toString(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: KSize.screenWidth > 300
                ? 18
                : KSize.getProportionateScreenWidth(18),
            color: KColors.whiteColor,
          ),
    );
  }

  Container dateWidget(BoxConstraints constraints, BuildContext context) {
    return Container(
      height: constraints.maxHeight * .7,
      width: KSize.screenWidth > 400
          ? 60
          : KSize.screenWidth > 300
              ? 50
              : KSize.screenWidth * .18,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
          color: KColors.greenColor, borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          dayDateWidget(context),
          numberOfDateWidget(context),
          monthDateWidget(context),
        ],
      ),
    );
  }

  FittedBox monthDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        KConstant.monthName(int.parse(HomeCubit.get(context).lastAppointmentData.date.split("-")[1])),
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 12
                  : KSize.getProportionateScreenWidth(12),
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  FittedBox numberOfDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        HomeCubit.get(context).lastAppointmentData.date.split("-").last.toString(),
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 16
                  : KSize.getProportionateScreenWidth(16),
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }

  FittedBox dayDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        KConstant.getDayName(HomeCubit.get(context).lastAppointmentData.date),
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: KSize.screenWidth > 400
                  ? 10
                  : KSize.getProportionateScreenWidth(10),
              color: KColors.blackColorWithNotOpacity,
            ),
      ),
    );
  }


  ///
  ///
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
