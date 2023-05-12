import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';
import 'package:wqty/home/presentation/widgets/search_by_name.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        title: Text(
          KString.homeSearch,
          style: Theme.of(context).textTheme.subtitle1!.copyWith(
            fontSize: 15,
            color: KColors.blackColorWithNotOpacity,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {},
          builder: (context, state) {
            return SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  SearchByNameOrCategory(
                    ///
                      nameForName: true,
                      textController:
                          HomeCubit.get(context).searchTextController,
                      globalKey: HomeCubit.get(context).searchGlobalKey,
                      isSearch: true,
                      onSubmitted: (String? value) {
                        HomeCubit.get(context).search();
                      }),
                  const SizedBox(
                    height: 20,
                  ),
                  (HomeCubit.get(context).searchTextController.text.isEmpty ||
                          HomeCubit.get(context).searchProviders.isEmpty)
                      ? Container(
                          height: 200,
                          alignment: Alignment.bottomCenter,
                          child: const Text("Not Item"),
                        )
                      : state is OnSearchLoadingState
                          ? Container(
                              height: 200,
                              alignment: Alignment.bottomCenter,
                              child: const CircularProgressIndicator(),
                            )
                          : SizedBox(
                              height: 500,
                              child: ListView.separated(
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return buildProvider(
                                      context,
                                      HomeCubit.get(context)
                                          .searchProviders[index]
                                          .id);
                                },
                                separatorBuilder: (context, index) {
                                  return const SizedBox(
                                    height: 15,
                                  );
                                },
                                itemCount: HomeCubit.get(context)
                                    .searchProviders
                                    .length,
                              ),
                            ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildProvider(context, int id) {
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
