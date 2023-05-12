import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/sub_categories/sub_categories_response.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/providers_screen.dart';
import 'package:wqty/home/presentation/screens/search_screen.dart';
import 'package:wqty/home/presentation/widgets/search_by_name.dart';

class SubCategoriesScreen extends StatelessWidget {

  const SubCategoriesScreen({ Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);

    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          KString.subCategoryTitle,
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 20,
                color: KColors.blackColor,
              ),
          // style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              buildSearchWidget(context),
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              majorsText(context, KString.subCategoryMajorText),
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              subCategoriesMethod(),
              Divider(color: Colors.grey.withOpacity(.4)),
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              majorsText(context, KString.subCategoryOtherMajorText),
              SizedBox(height: KSize.getProportionateScreenHeight(20)),
              majorDesign(context,subCategory: null),
              Divider(color: Colors.grey.withOpacity(.4)),
            ],
          ),
        ),
      ),
    );
  }


  Text majorsText(BuildContext context,String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 20
                : KSize.screenWidth > 400
                    ? KSize.getProportionateScreenHeight(20)
                    : ((KSize.screenWidth + KSize.screenHeight) / 2) * .038,
            color: KColors.blackColorWithNotOpacity,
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
        nameForName: false,

      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> subCategoriesMethod() {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is OnGetSubCategoriesLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: KColors.blackColor,
            ),
          );
        } else {
          return ListView.separated(
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) {
              return Divider(color: Colors.grey.withOpacity(.4));
            },
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () async {
                  HomeCubit.get(context).getProviders(HomeCubit.get(context)
                      .dataOfAllSubCategories
                      .subCategories[index]
                      .id);
                  KConstant.navigateToNextScreen(
                      context,
                      ProvidersScreen(
                        majorName: HomeCubit.get(context)
                            .dataOfAllSubCategories
                            .subCategories[index]
                            .title,
                      ));
                },
                child: majorDesign(context,
                    subCategory: HomeCubit.get(context)
                        .dataOfAllSubCategories
                        .subCategories[index]),
              );
            },
            itemCount: HomeCubit.get(context)
                .dataOfAllSubCategories
                .subCategories
                .length,
          );
        }
      },
    );
  }

  Row majorDesign(context,{required SubCategory? subCategory }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        subCategory != null
            ? CachedNetworkImage(
                imageUrl: subCategory!.image,
                placeholder: (context, url) =>
                    const CircularProgressIndicator(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              )
            : Image.asset("assets/images/coming_soon.png"),
        SizedBox(width: KSize.getProportionateScreenWidth(10)),
        Text(subCategory !=null ?subCategory.title :KString.subCategoryComingSoonText,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                    ? 20
                    : KSize.screenWidth > 400
                        ? KSize.getProportionateScreenHeight(20)
                        : ((KSize.screenWidth + KSize.screenHeight) / 2) * .028,
                color: KColors.blackColorWithNotOpacity,
              ),),
        const Spacer(),
         Icon(
          Icons.arrow_forward_ios_rounded,
          size: 20,
          color: KColors.blackColorWithNotOpacity,
        ),
      ],
    );
  }

}
