import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/home/domain/entities/category.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/providers_screen.dart';
import 'package:wqty/features/home/presentation/screens/search_screen.dart';
import 'package:wqty/features/home/presentation/screens/sub_category_screen.dart';
import 'package:wqty/features/home/presentation/widgets/provider_design.dart';
import 'package:wqty/features/home/presentation/widgets/search_by_name.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';
import 'package:wqty/features/schedule/presentation/screens/schedule_details_screen.dart';

class HomeBodyScreen extends StatelessWidget {
  final NetworkInfo networkInfo;
   HomeBodyScreen({super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30.h),
          welcomeText(context),
          SizedBox(height: 10.h),
          howAreYouText(context),
          SizedBox(height: 15.h),
          buildSearchWidget(context),
          SizedBox(height: 25.h),
          categoriesText(context),
          SizedBox(height: 15.h),
          buildCategories(context),
          SizedBox(height: 25.h),
          upComingAppointmentTextWidget(context),
          SizedBox(height: 15.h),
          spaceOfUpcomingAppointment(),
          SizedBox(height: 25.h),
          popularProviderTextWidget(context),
          SizedBox(height: 20.h),
          popularProviderWidget(),
          SizedBox(
            height: 30.h,
          ),
        ],
      ),
    );
  }

  Text welcomeText(BuildContext context) {
    return Text(
      AppStrings.homeNameText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 15.sp,
            color: KColors.resentInColor,
          ),
    );
  }

  Text howAreYouText(BuildContext context) {
    return Text(
      AppStrings.homeText1,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 26.sp,
            color: KColors.babyDarkColor,
          ),
    );
  }

  Widget buildSearchWidget(context) {
    return GestureDetector(
      onTap: () {
        HomeCubit.get(context).clearSearchBar();
        KConstant.navigateToNextScreen(context,  SearchScreen(isName: true,));
      },
      child: const SearchByNameOrCategory(
        isSearch: false,
      ),
    );
  }

  Text categoriesText(BuildContext context) {
    return Text(
      AppStrings.homeCategoriesText,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 15.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  BlocBuilder buildCategories(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetCategoriesLoadingState ||
            current is OnGetCategoriesErrorState ||
            current is OnGetCategoriesSuccessState ||
            current is OnGetCategoriesSuccessState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        if (state is OnGetCategoriesLoadingState) {
          return Center(
              child: CircularProgressIndicator(
            color: KColors.blackColorMediumSize,
          ));
        }
        else if (state is OnGetCategoriesErrorState ||
            state is OnGetCategoriesCatchErrorState) {
          return Center(
            child: Icon(
              Icons.network_check_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        }
        else if (HomeCubit.get(context).allCategories.isEmpty) {
          return Center(
            child: Icon(
              Icons.category_rounded,
              color: KColors.blackColorMediumSize,
            ),
          );
        } else {
          return SizedBox(
            height: 90.h,
            child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(
                    width: 25.w,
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
            if(await networkInfo.isOnline ==false && CacheHelper.getStringDataFromShared(AppStrings.saveGetProvidersToShared(category.id)) == null){
              KConstant.errorAlertDialog(context,ImageAsset.networkErrorImage,AppStrings.netWorkErrorText,null);
            }else{
              HomeCubit.get(context).getProviders(category.id);
              KConstant.navigateToNextScreen(
                  context,
                  ProvidersScreen(
                    majorName: category.title,
                  ));
            }
          } else {
            if(await networkInfo.isOnline ==false && CacheHelper.getStringDataFromShared(AppStrings.saveSubCategoriesToShared(category.id)) == null){
              KConstant.errorAlertDialog(context,ImageAsset.networkErrorImage,AppStrings.netWorkErrorText,null);
            }else{
            HomeCubit.get(context).getSubCategories(category.id);
            KConstant.navigateToNextScreen(
                context,  SubCategoriesScreen());
            }
          }
      },
      child: Container(
        width: 90.w,
        height: 90.h,
        decoration: BoxDecoration(
          color: KColors.categoriesColor,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CachedNetworkImage(
              imageUrl: category.image,
              color: KColors.blackColorMediumSize,
              placeholder: (context, url) => Center(
                child: CircularProgressIndicator(
                  color: KColors.blackColorMediumSize,
                ),
              ),
              errorWidget: (context, url, error) =>  Icon(Icons.error,color: KColors.errorColor,),
            ),
            Text(
              category.title,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 15.sp,
                    color: KColors.blackColorMediumSize,
                  ),
            ),
          ],
        ),
      ),
    );
  }


  Row upComingAppointmentTextWidget(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          child: Text(
            AppStrings.homeComingAppointmentText,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontSize: 15.sp,
                  color: KColors.blackColorMediumSize,
                ),
          ),
        ),
        const Spacer(),
        InkWell(
          onTap: () {
            ///
            ///
            // if(MyConnectivity.isOnline()){
            //
            // }else{
            //   KConstant.toast(AppStrings.errorToast);
            // }
            BottomNavBarCubit.get(context).changeIndex(1);
          },
          child: Text(
            AppStrings.homeSeeAllText,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 12.sp,
                  color: KColors.blackColorMediumSize,
                ),
          ),
        ),
      ],
    );
  }


  Widget spaceOfUpcomingAppointment() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetLastAppointmentLoadingState ||
            current is OnGetLastAppointmentErrorState ||
            current is OnGetLastAppointmentSuccessState ||
            current is OnGetLastAppointmentCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        // return buildNoUpComingAppointment(context);
        return
          state is OnGetLastAppointmentLoadingState
            ? Center(
                child: CircularProgressIndicator(
                  color: KColors.blackColorMediumSize,
                ),
              )
            : HomeCubit.get(context).lastAppointmentData !=null
                ? buildUpComingAppointmentWidget(context)
                : buildNoUpComingAppointment(context);
      },
    );
  }

  Widget buildUpComingAppointmentWidget(BuildContext context) {
    return InkWell(
      onTap: () {
        ///
        ///
        // if (MyConnectivity.isOnline()) {
          ScheduleCubit.get(context).getScheduleDetailsById(
              HomeCubit.get(context).lastAppointmentData!.id);
          KConstant.navigateToNextScreen(
              context, const ScheduleDetailsScreen());
        // } else {
        //   KConstant.toast(AppStrings.errorToast);
        // }
        ScheduleCubit.get(context).getScheduleDetailsById(
            HomeCubit.get(context).lastAppointmentData!.id);
        KConstant.navigateToNextScreen(context, const ScheduleDetailsScreen());
      },
      child: Container(
        height: 90.h,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: KColors.blackColorMediumSize,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            dateWidget(context, true),
            SizedBox(width: 15.w),
            providerDataWidget(context),
            const Spacer(),
            providerImageWidget(context),
          ],
        ),
      ),
    );
  }

  Container dateWidget(BuildContext context, bool isUpcoming) {
    return Container(
      height: 70.h,
      width: 50.w,
      padding: EdgeInsets.all(5.r),
      decoration: BoxDecoration(
        color: KColors.greenColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          dayDateWidget(context, isUpcoming),
          numberOfDateWidget(context, isUpcoming),
          monthDateWidget(context, isUpcoming),
        ],
      ),
    );
  }

  FittedBox dayDateWidget(BuildContext context, bool isUpcoming) {
    return FittedBox(
      child: Text(
        KConstant.getDayName(isUpcoming
            ? HomeCubit.get(context).lastAppointmentData!.date
            : DateTime.now().toString()),
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 10.sp,
              color: KColors.blackColorMediumSize,
            ),
      ),
    );
  }

  FittedBox numberOfDateWidget(BuildContext context, bool isUpcoming) {
    return FittedBox(
      child: Text(
        isUpcoming
            ? HomeCubit.get(context)
                .lastAppointmentData!
                .date
                .split("-")
                .last
                .toString()
            : "${DateTime.now().day}",
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: 16.sp,
              color: KColors.blackColorMediumSize,
            ),
      ),
    );
  }

  FittedBox monthDateWidget(BuildContext context, bool isUpcoming) {
    return FittedBox(
      child: Text(
        KConstant.monthName(isUpcoming
            ? int.parse(
                HomeCubit.get(context).lastAppointmentData!.date.split("-")[1])
            : DateTime.now().month),
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: 12.sp,
              color: KColors.blackColorMediumSize,
            ),
      ),
    );
  }

  Container providerDataWidget(BuildContext context) {
    return Container(
      width: 110.w,
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          providerNameWidget(context),
          SizedBox(height: 3.h),
          providerMajorWidget(context),
          SizedBox(height: 6.h),
          providerTimeWidget(context),
        ],
      ),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).lastAppointmentData!.provider.name.toString(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 15.sp,
            color: KColors.whiteColor,
          ),
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
      ///
      ///
      HomeCubit.get(context).lastAppointmentData!.provider.specialist ?? "",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 8.sp,
            color: KColors.whiteThinkColor,
          ),
    );
  }

  Row providerTimeWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          Icons.access_time,
          color: KColors.whiteColor,
          size: 12.r,
        ),
        SizedBox(width: 8.w),
        SizedBox(
          width: 70.w,
          child: Text(
            HomeCubit.get(context).lastAppointmentData!.time,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 8.sp,
                  color: KColors.whiteColor,
                ),
          ),
        ),
      ],
    );
  }

  Widget providerImageWidget(BuildContext context) {
    return  ClipOval(
      child: CachedNetworkImage(
        width: 70.r,
        height: 70.r,
        fit: BoxFit.fill,
        imageUrl: HomeCubit.get(context).lastAppointmentData!.provider.photo!,
        placeholder: (context, url) => Center(
          child: CircularProgressIndicator(
            color: KColors.blackColorMediumSize,
          ),
        ),
        errorWidget: (context, url, error) => Container(color: KColors.greenColor,),
      ),
    );
  }


  Widget buildNoUpComingAppointment(BuildContext context) {
    return Container(
      height: 90.h,
      width: MediaQueryValues(context).width,
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: KColors.blackColorMediumSize,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          dateWidget(context, false),
          SizedBox(width: 15.w),
          dataOfAppointmentNotFound(context),
        ],
      ),
    );
  }

  Column dataOfAppointmentNotFound(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 5.h),
        noUpcomingAppointment(context),
        SizedBox(height: 5.h),
        makeAppointmentTextWidget(context),
      ],
    );
  }

  Widget noUpcomingAppointment(BuildContext context) {
    return
      MediaQueryValues(context).width>400?
      Text(
        AppStrings.homeNoComingAppointment,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          fontSize: 15.sp,
          color: KColors.whiteColor,
        ),
      ):
      SizedBox(
        width: 200.w,
        child: FittedBox(
          child: Text(
            AppStrings.homeNoComingAppointment,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontSize: 15.sp,
                  color: KColors.whiteColor,
                ),
          ),
        ),
      );
  }

  Text makeAppointmentTextWidget(BuildContext context) {
    return Text(
      AppStrings.homeNoComingAppointmentMakeOne,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 8.sp,
            color: KColors.whiteThinkColor,
          ),
    );
  }

  Row popularProviderTextWidget(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          ImageAsset.homePopularImage,
        ),
        SizedBox(
          width: 8.w,
        ),
        Text(
          AppStrings.homePopularText,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 15.sp,
                color: KColors.blackColorMediumSize,
              ),
        ),
        const Spacer(),
        InkWell(
          onTap: () {
            ///
            ///
          },
          child: Text(
            AppStrings.homeSeeAllText,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize: 12.sp,
                  color: KColors.blackColorMediumSize,
                ),
          ),
        ),
      ],
    );
  }


  BlocBuilder popularProviderWidget() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetPopularProvidersLoadingState ||
            current is OnGetPopularProvidersSuccessState ||
            current is OnGetPopularProvidersErrorState ||
            current is OnGetPopularProviderCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        if(state is OnGetPopularProvidersLoadingState){
         return Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorMediumSize,
            ),
          );
        }else if((state is OnGetPopularProvidersErrorState ||
            state is OnGetPopularProviderCatchErrorState)){
          return Center(
            child: Icon(
              Icons.network_check_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        }else if(HomeCubit.get(context).popularProviders.isEmpty){
          return Center(
            child: Icon(
              Icons.people_alt_outlined,
              color: KColors.blackColorMediumSize,
            ),
          );
        }else{
          return Column(
              children: HomeCubit.get(context).popularProviders.map(
                    (e) {
                  return Container(
                    height: MediaQueryValues(context).width < 120
                        ? 130.h
                        : MediaQueryValues(context).width < 200
                        ? 150.h
                        : 180.h,
                    margin: EdgeInsets.symmetric(vertical: 8.h),
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          width: 20.w,
                        );
                      },
                      itemBuilder: (context, index) {
                        // return Text("data");
                        return SizedBox(
                            width:MediaQueryValues(context).width * .85,
                            child:
                            ProviderDesign(provider: e.popular[index]));
                      },
                      itemCount: e.popular.length,
                    ),
                  );
                },
              ).toList());
        }
      },
    );
  }
}
