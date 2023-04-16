import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/categories/categories_response.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/providers_screen.dart';
import 'package:wqty/home/presentation/screens/sub_category_screen.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         const SizedBox(
            height: 15,
          ),
          ///
          Text(
            "Good Morning ! Ahmed",
            style: Theme.of(context).textTheme.headline1!.copyWith(
                  fontSize: 15,
                  color: KColors.greyColorWithNotOpacityThink,
                ),
          ),
          Text(
            KString.homeText1,
            style: Theme.of(context).textTheme.subtitle1!.copyWith(
                  fontSize: 26,
                  color: KColors.forgetPasswordColor,
                ),
          ),
         const SizedBox(
            height: 20,
          ),
          ///
          buildSearchWidget(context),
          const SizedBox(
            height: 20,
          ),
          Text(
            KString.homeCategoriesText,
            style: Theme.of(context).textTheme.subtitle1!.copyWith(
                  fontSize: 15,
                  color: KColors.blackColorWithNotOpacity,
                ),
          ),
          const SizedBox(
            height: 20,
          ),
          buildCategories(context),
          const SizedBox(
            height: 20,
          ),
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

  BlocConsumer<HomeCubit, HomeState> buildCategories(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        ///
        if (state is OnGetCategoriesLoadingState) {
          return Center(
              child: CircularProgressIndicator(
            color: KColors.blackColor,
          ));
        } else {
          return  SizedBox(
            height: 90,
            child: ListView.separated(
                separatorBuilder: (context, index) {
                  return const SizedBox(
                    width: 20,
                  );
                },
                scrollDirection: Axis.horizontal,
                physics:const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: HomeCubit.get(context)
                    .dataOfAllCategories
                    .categories
                    .length,
                itemBuilder: (context, index) {
                  return buildCategory(HomeCubit.get(context)
                      .dataOfAllCategories
                      .categories[index],context);
                }),
          );
        }
      },
    );
  }

  Widget buildCategory(Category category,context) {
    return InkWell(
      onTap: () async {
        if (category.categoryCounts == 0) {
          ///
            HomeCubit.get(context).getProviders(category.id);
            KConstant.navigateToNextScreen(context, ProvidersScreen(majorName: category.title,));

        } else {
          HomeCubit.get(context).getSubCategories(category.id);
          KConstant.navigateToNextScreen(
              context, const SubCategoriesScreen());
        }
      },
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: KColors.categoriesColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CachedNetworkImage(
              imageUrl: KApiConstant.baseUrl+category.image,
              placeholder: (context, url) => const CircularProgressIndicator(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Text(
              category.title,
              style: Theme.of(context).textTheme.subtitle1!.copyWith(
                fontSize: 15,
                color: KColors.blackColorWithNotOpacity,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildUpComingAppointment() {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: HexColor("0A2640"),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 84,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(8)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const[
                Text("Monday"),
                Text("16"),
                Text("Dec"),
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
                const Text(
                  "Dr.Mohammed ",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const Text(
                  "Dental Specialist",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w400),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const[
                     Icon(
                      Icons.access_time,
                      color: Colors.white,
                      size: 15,
                    ),
                    Text(
                      "11:00 - 12:00 PM",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 35,
            backgroundColor: Colors.greenAccent,
          ),
        ],
      ),
    );
  }

  Widget buildSearchWidget(context) {
    return Form(
      // key: gl,
      child: TextFormField(
        textInputAction: TextInputAction.done,
        // controller: tx,
        cursorColor: Colors.black45,
        textAlign: TextAlign.start,
        enableSuggestions: true,
        keyboardType: TextInputType.text,
        style: Theme.of(context).textTheme.headline4,
        decoration: InputDecoration(
          prefixIcon:const Icon(Icons.search),
          suffixIcon: const Icon(Icons.filter_1_outlined),
          hintText: "Search ",
          hintStyle: Theme.of(context).textTheme.headline4,
          contentPadding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
          filled: true,
          fillColor: KColors.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }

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
