import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/providers_screen.dart';
import 'package:wqty/features/home/presentation/screens/search_screen.dart';
import 'package:wqty/core/widgets/error_widget.dart';
import 'package:wqty/features/home/presentation/widgets/search_by_name.dart';
import 'package:wqty/features/home/presentation/widgets/sub_category_design.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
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
            Divider(color: Colors.grey.withOpacity(.4)),
            SizedBox(height: 15.h),
            majorsText(context, AppStrings.subCategoryOtherMajorText),
            SizedBox(height: 10.h),
            const SubCategoryDesign(subCategory: null),
            Divider(color: Colors.grey.withOpacity(.4)),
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
              color: KColors.blackColorWithNotOpacity,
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
        KConstant.navigateToNextScreen(context, const SearchScreen(isName: false,));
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
            color: KColors.blackColorWithNotOpacity,
          ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> subCategoriesMethod() {
    return BlocConsumer<HomeCubit, HomeState>(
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
      listener: (context, state) {},
      builder: (context, state) {
        if (state is OnGetSubCategoriesLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorWithNotOpacity,
            ),
          );
        } else if (state is OnGetSubCategoriesErrorState || state is OnGetSubCategoriesCatchErrorState) {
          return  const ErrorShape();
        }  else {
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
                  // if(MyConnectivity.isOnline()){
                    HomeCubit.get(context).getProviders(
                        HomeCubit.get(context).allSubCategories[index].id);
                    KConstant.navigateToNextScreen(
                        context,
                        ProvidersScreen(
                          majorName: HomeCubit.get(context)
                              .allSubCategories[index]
                              .title,
                        ));
                  // }else{
                  //   KConstant.toast(AppStrings.errorToast);
                  // }

                },
                child: SubCategoryDesign(subCategory:HomeCubit.get(context).allSubCategories[index] ,),
              );
            },
            itemCount: HomeCubit.get(context).allSubCategories.length,
          );
        }
      },
    );
  }
}
