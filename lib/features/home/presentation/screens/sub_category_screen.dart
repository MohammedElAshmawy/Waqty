import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/providers_screen.dart';
import 'package:wqty/features/home/presentation/screens/search_screen.dart';
import 'package:wqty/features/home/presentation/widgets/search_by_name.dart';
import 'package:wqty/features/home/presentation/widgets/sub_category_design.dart';

class SubCategoriesScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

  SubCategoriesScreen({super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: subCategoryAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h),
            buildSearchWidget(context),
            SizedBox(height: 16.h),
            majorsText(context, AppStrings.subCategoryMajorText),
            SizedBox(height: 20.h),
            subCategoriesMethod(),
            Divider(color: KColors.dividerColor),
            SizedBox(height: 15.h),
            majorsText(context, AppStrings.subCategoryOtherMajorText),
            SizedBox(height: 10.h),
            const SubCategoryDesign(subCategory: null),
            Divider(color: KColors.dividerColor),
          ],
        ),
      ),
    );
  }

  AppBar subCategoryAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          size: 24.r,
          color: KColors.blackColor,
        ),
        onPressed: () {
          Navigator.of(context).pop(context);
        },
      ),
      title: Text(
        AppStrings.subCategoryTitle,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 20.sp,
              color: KColors.blackColorMediumSize,
            ),
        // style: TextStyle(color: Colors.black),
      ),
      centerTitle: false,
    );
  }

  Widget buildSearchWidget(context) {
    return GestureDetector(
      onTap: () {
        HomeCubit.get(context).clearSearchBar();
        KConstant.navigateToNextScreen(
            context,
             SearchScreen(
              isName: false,
            ));
      },
      child: const SearchByNameOrCategory(
        isSearch: false,
      ),
    );
  }

  Text majorsText(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  BlocBuilder subCategoriesMethod() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetSubCategoriesLoadingState ||
            current is OnGetSubCategoriesSuccessState ||
            current is OnGetSubCategoriesErrorState ||
            current is OnGetSubCategoriesCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        if (state is OnGetSubCategoriesLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorMediumSize,
            ),
          );
        } else if (state is OnGetSubCategoriesErrorState ||
            state is OnGetSubCategoriesCatchErrorState) {
          return Center(
            child: Icon(
              Icons.network_check_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        } else if (HomeCubit.get(context).allSubCategories.isEmpty) {
          return Center(
            child: Icon(
              Icons.people_alt_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        } else {
          return ListView.separated(
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) {
              return Divider(color: KColors.dividerColor);
            },
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () async {
                  if (await networkInfo.isOnline == false &&
                      CacheHelper.getStringDataFromShared(
                              AppStrings.saveGetProvidersToShared(
                                  HomeCubit.get(context)
                                      .allSubCategories[index]
                                      .id)) ==
                          null) {
                    if (context.mounted) {
                      KConstant.errorAlertDialog(
                          context,
                          ImageAsset.networkErrorImage,
                          AppStrings.netWorkErrorText,
                          null);
                    } else {
                      return;
                    }
                  } else {
                    if (context.mounted) {
                      HomeCubit.get(context).getProviders(
                          HomeCubit.get(context).allSubCategories[index].id);
                      KConstant.navigateToNextScreen(
                          context,
                          ProvidersScreen(
                            majorName: HomeCubit.get(context)
                                .allSubCategories[index]
                                .title,
                          ));
                    } else {
                      return;
                    }
                  }
                },
                child: SubCategoryDesign(
                  subCategory: HomeCubit.get(context).allSubCategories[index],
                ),
              );
            },
            itemCount: HomeCubit.get(context).allSubCategories.length,
          );
        }
      },
    );
  }
}
