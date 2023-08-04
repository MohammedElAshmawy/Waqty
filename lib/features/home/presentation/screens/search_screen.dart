import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/home/domain/entities/category.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/providers_screen.dart';
import 'package:wqty/features/home/presentation/widgets/provider_design.dart';
import 'package:wqty/features/home/presentation/widgets/search_by_name.dart';
import 'package:wqty/features/home/presentation/widgets/sub_category_design.dart';

class SearchScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

  final bool isName;

  SearchScreen({required this.isName, super.key}) : networkInfo = getIt();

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
                color: KColors.blackColorMediumSize,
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
                onSubmitted: (String? value)async {
                  if (await networkInfo.isOnline) {
                    if(context.mounted){
                      HomeCubit.get(context).search();
                    }else{
                      return;
                    }
                  } else {
                    if (context.mounted) {
                      KConstant.errorAlertDialog(
                          context,
                          ImageAsset.networkErrorImage,
                          AppStrings.netWorkErrorText,
                          null);
                    } else {
                      return;
                    }
                  }
                }),
            SizedBox(height: 30.h),
            Expanded(child: providerSearchedWidget())
          ],
        ),
      ),
    );
  }

  BlocBuilder providerSearchedWidget() {
    return BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnSearchLoadingState ||
              current is OnSearchErrorState ||
              current is OnSearchSuccessState ||
              current is OnSearchCatchErrorState;
        },

        builder: (context, state) {
          List<Provider> providers = HomeCubit.get(context).searchProviders;
          List<Category> categories = HomeCubit.get(context).searchCategories;
           if(state is OnSearchLoadingState){
            return Center(child: onLoadingWidget());
          }else if(HomeCubit.get(context).searchTextController.text.isEmpty){
             return Container();
           }else if(state is OnSearchSuccessState){
             if((providers.isNotEmpty && isName)){
               return searchDataWidget(providers, context);
             }else if(categories.isNotEmpty && !isName){
               return searchSubCategoryDataWidget(context, categories);
             }else{
               return Center(
                   child: noProviderSearchedWidget(context));
             }
           }else{
             return Center(child: noProviderSearchedWidget(context));
           }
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
                onTap: () async{
                  if (await networkInfo.isOnline) {
                    if(context.mounted){
                      HomeCubit.get(context).getProviders(
                          HomeCubit.get(context).allSubCategories[index].id);
                      KConstant.navigateToNextScreen(
                          context,
                          ProvidersScreen(
                            majorName: HomeCubit.get(context)
                                .allSubCategories[index]
                                .title,
                          ));
                    }else{
                      return;
                    }
                  } else {
                    if(context.mounted){
                      KConstant.errorAlertDialog(
                          context,
                          ImageAsset.networkErrorImage,
                          AppStrings.netWorkErrorText,
                          null);
                    }else{
                      return;
                    }
                  }
                },
                child: SubCategoryDesign(subCategory: subCategories[index]));
          },
          separatorBuilder: (context, index) {
            return Divider(color: KColors.dividerColor);
          },
          itemCount: HomeCubit.get(context).searchCategories.length,
        ),
        Divider(color: KColors.dividerColor),
      ],
    );
  }

  Container onLoadingWidget() {
    return Container(
      height: 200.h,
      alignment: Alignment.bottomCenter,
      child: CircularProgressIndicator(
        color: KColors.blackColorMediumSize,
      ),
    );
  }

  Widget noProviderSearchedWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Flexible(child: SvgPicture.asset(ImageAsset.noScheduleImage)),
        SizedBox(height: 20.h),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: MediaQueryValues(context).height > 280
                      ? 12.sp
                      : MediaQueryValues(context).height > 260
                          ? 5.sp
                          : 3.sp,
                  height: 1.4.h,
                  color: KColors.blackColorMediumSize,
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
