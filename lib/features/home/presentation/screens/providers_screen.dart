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
import 'package:wqty/features/home/domain/entities/provider.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/search_screen.dart';
import 'package:wqty/features/home/presentation/widgets/provider_design.dart';
import 'package:wqty/features/home/presentation/widgets/search_by_name.dart';

class ProvidersScreen extends StatelessWidget {
  final NetworkInfo networkInfo;
  final String majorName;

  ProvidersScreen({required this.majorName,super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar:providersAppBar(context),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 25.h),
            buildSearchWidget(context),
            SizedBox(height: 10.h),
            Expanded(child: showProviders()),
          ],
        ),
      ),
    );
  }

  AppBar providersAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: KColors.backgroundColor,
      surfaceTintColor: KColors.backgroundColor,
      shadowColor: KColors.backgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18.r,
          color: KColors.blackColor,
        ),
        onPressed: () {
          Navigator.of(context).pop(context);
        },
      ),
      title: MediaQuery.of(context).size.width < 250
          ? SizedBox(
              width: 200.w,
              child: FittedBox(
                child: Row(
                  children: [
                    Image.asset(
                      ImageAsset.homePopularImage,
                    ),
                    SizedBox(
                      width: 8.w,
                    ),
                    Text(
                      "${AppStrings.homePopularText} $majorName",
                      style:
                          Theme.of(context).textTheme.displayMedium!.copyWith(
                                fontSize: 20.sp,
                                color: KColors.blackColorMediumSize,
                              ),
                      // style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            )
          : Row(
              children: [
                SvgPicture.asset(
                  ImageAsset.homePopularImage,
                ),
                SizedBox(
                  width: 8.w,
                ),
                Text(
                  "${AppStrings.homePopularText} $majorName",
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: 20.sp,
                        color: KColors.blackColorMediumSize,
                      ),
                  // style: TextStyle(color: Colors.black),
                ),
              ],
            ),
      centerTitle: false,
    );
  }

  Widget buildSearchWidget(context) {
    return GestureDetector(
      onTap: () {
        HomeCubit.get(context).clearSearchBar();
        KConstant.navigateToNextScreen(context,  SearchScreen(isName:true));
      },
      child: const SearchByNameOrCategory(
        isSearch: false,
      ),
    );
  }

  BlocBuilder showProviders() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetProvidersLoadingState ||
            current is OnGetProvidersErrorState ||
            current is OnGetProvidersSuccessState ||
            current is OnGetProviderCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        List<Provider> providers = HomeCubit.get(context).allProviders;
        if (state is OnGetProvidersLoadingState) {
          return Center(
              child: CircularProgressIndicator(
            color: KColors.blackColorMediumSize,
          ));
        } else if (state is OnGetProvidersErrorState ||state is OnGetProviderCatchErrorState) {
          return Center(
            child: Icon(
              Icons.network_check_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        }else if (providers.isEmpty) {
          return Center(
            child: Icon(
              Icons.people_alt_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        }else {
          return ListView.separated(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              separatorBuilder: (context, index) {
                return SizedBox(height: 20.h);
              },
              itemBuilder: (context, index) {
                return ProviderDesign(provider: providers[index]);
              },
              itemCount: providers.length);
        }
      },
    );
  }
}
