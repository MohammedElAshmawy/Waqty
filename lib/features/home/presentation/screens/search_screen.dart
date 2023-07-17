import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/domain/entities/category.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/providers_screen.dart';
import 'package:wqty/features/home/presentation/widgets/provider_design.dart';
import 'package:wqty/features/home/presentation/widgets/search_by_name.dart';
import 'package:wqty/features/home/presentation/widgets/sub_category_design.dart';

class SearchScreen extends StatelessWidget {
  final bool isName;

  const SearchScreen({required this.isName, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: KColors.backgroundColor,
        surfaceTintColor: KColors.backgroundColor,
        shadowColor: KColors.backgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18.r,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          AppStrings.homeSearch,
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 16.sp,
                color: KColors.blackColorWithNotOpacity,
              ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 40.h),
            SearchByNameOrCategory(
                textController: HomeCubit.get(context).searchTextController,
                globalKey: HomeCubit.get(context).searchGlobalKey,
                isSearch: true,
                onSubmitted: (String? value) {
                  if (MyConnectivity.isOnline()) {
                    HomeCubit.get(context).search();
                  } else {
                    KConstant.toast(AppStrings.errorToast);
                  }
                }),
            SizedBox(height: 30.h),
            Expanded(child: providerSearchedWidget())
          ],
        ),
      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> providerSearchedWidget() {
    return BlocConsumer<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnSearchLoadingState ||
              current is OnSearchErrorState ||
              current is OnSearchSuccessState ||
              current is OnSearchCatchErrorState;
        },
        listener: (context, state) {},
        builder: (context, state) {
          List<Provider> providers = HomeCubit.get(context).searchProviders;
          List<Category> categories = HomeCubit.get(context).searchCategories;
          return state is OnSearchLoadingState
              ? (Center(child: onLoadingWidget()))
              : (HomeCubit.get(context).searchTextController.text.isEmpty)
                  ? Container()
                  : state is OnSearchSuccessState
                      ? ((providers.isNotEmpty && isName)
                          ? searchDataWidget(providers, context)
                          : (categories.isNotEmpty && !isName)
                              ? searchSubCategoryDataWidget(context, categories)
                              : Center(
                                  child: noProviderSearchedWidget(context)))
                      : Center(child: noProviderSearchedWidget(context));
        });
  }

  Widget searchDataWidget(List<Provider> providers, BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return ProviderDesign(provider: providers[index]);
      },
      separatorBuilder: (context, index) {
        return SizedBox(
          height: 20.h,
        );
      },
      itemCount: HomeCubit.get(context).searchProviders.length,
    );
  }

  Widget searchSubCategoryDataWidget(
      BuildContext context, List<Category> subCategories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return InkWell(
                onTap: () {
                  if (MyConnectivity.isOnline()) {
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
                    KConstant.toast(AppStrings.errorToast);
                  }
                },
                child: SubCategoryDesign(subCategory: subCategories[index]));
          },
          separatorBuilder: (context, index) {
            return Divider(color: Colors.grey.withOpacity(.4));
          },
          itemCount: HomeCubit.get(context).searchCategories.length,
        ),
        Divider(color: Colors.grey.withOpacity(.4)),
      ],
    );
  }

  Container onLoadingWidget() {
    return Container(
      height: 200.h,
      alignment: Alignment.bottomCenter,
      child: CircularProgressIndicator(
        color: KColors.blackColor,
      ),
    );
  }

  Widget noProviderSearchedWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Flexible(child: Image.asset(AppStrings.noScheduleImage)),
        SizedBox(height: 20.h),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: MediaQuery.of(context).size.height > 280
                      ? 12.sp
                      : MediaQuery.of(context).size.height > 260
                          ? 5.sp
                          : 3.sp,
                  height: 1.4.h,
                  color: KColors.blackColorWithNotOpacity,
                ),
            children: [
              textSpanWidget(AppStrings.searchNotFoundText1, KColors.errorColor),
              textSpanWidget(AppStrings.searchNotFoundText2, null),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
      ],
    );
  }

  TextSpan textSpanWidget(String text, Color? color) {
    return TextSpan(
      text: text,
      style: TextStyle(
        color: color,
      ),
    );
  }
}
