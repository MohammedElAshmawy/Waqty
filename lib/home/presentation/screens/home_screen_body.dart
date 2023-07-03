import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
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
      padding:  EdgeInsets.symmetric(horizontal: 24.w),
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
          InkWell(
              onTap:(){},
              child: buildUpComingAppointment()),
          SizedBox(height: 25.h),
          popularProviderTextWidget(context),
          SizedBox(height: 20.h),
          /// ///.............................///...............///
          ...HomeCubit.get(context)
              .allCategories
              .map(
                (e) {
                  List<int> provList= e.title.toString()=="clinics"?[1,2,3,4]:e.title.toString()=="salon"?[5,6,7]:[9,0];
                  return Text(provList.toString());
                },
              ).toList(),
         SizedBox(height: 50.h,),
        ],
      ),
    );
  }

  //Container(
  //                   height: 170.h,
  //                   margin: EdgeInsets.symmetric(vertical: 8.h),
  //                   child: ListView.separated(
  //                     scrollDirection: Axis.horizontal,
  //                     separatorBuilder: (context, index) {
  //                       return SizedBox(
  //                         width: 20.w,
  //                       );
  //                     },
  //                     itemBuilder: (context, index) {
  //                       return buildPopular();
  //                     },
  //                     itemCount: 5,
  //                   ),
  //                 );


  Text welcomeText(BuildContext context) {
    return Text(
      KString.homeNameText,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 15.sp,
        color: KColors.greyColorWithNotOpacityThink,
      ),
    );
  }

  Text howAreYouText(BuildContext context) {
    return Text(
      KString.homeText1,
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
            fontSize: 15.sp,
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
              imageUrl:category.image,
              placeholder: (context, url) => CircularProgressIndicator(
                color: KColors.blackColor,
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Text(
              category.title,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 15.sp,
                color: KColors.blackColorWithNotOpacity,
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
        Text(
          KString.homeComingAppointmentText,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 15.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
        ),
        const Spacer(),
        InkWell(
          onTap: () {},
          child: Text(
            KString.homeSeeAllText,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 12.sp,
              color: KColors.blackColorWithNotOpacity,
            ),
          ),
        ),
      ],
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
                    height: 90.h,
                    padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h,),
                    decoration: BoxDecoration(
                      color: KColors.blackColorWithNotOpacity,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        dateWidget(context),
                        SizedBox(width: 15.w,),
                        providerDataWidget(context),
                        const Spacer(),
                        providerImageWidget(context),
                      ],
                    ),
                  );
      },
    );
  }

  Container dateWidget(BuildContext context) {
    return Container(
      height: 70.h,
      width: 50.w,
      padding: EdgeInsets.all(5.r),
      decoration: BoxDecoration(
          color: KColors.greenColor,
          borderRadius: BorderRadius.circular(8.r),),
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

  FittedBox dayDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        KConstant.getDayName(HomeCubit.get(context).lastAppointmentData.date),
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 10.sp,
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
          fontSize: 16.sp,
          color: KColors.blackColorWithNotOpacity,
        ),
      ),
    );
  }

  FittedBox monthDateWidget(BuildContext context) {
    return FittedBox(
      child: Text(
        KConstant.monthName(int.parse(HomeCubit.get(context).lastAppointmentData.date.split("-")[1])),
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          fontSize: 12.sp,
          color: KColors.blackColorWithNotOpacity,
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
      HomeCubit.get(context).lastAppointmentData.provider.name.toString(),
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
      HomeCubit.get(context).lastAppointmentData.provider.specialist??"Dental Specialist",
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
          color: Colors.white,
          size: 12.r,
        ),
        SizedBox(width: 8.w),
        SizedBox(
          width: 70.w,
          child: Text(
            HomeCubit.get(context).lastAppointmentData.time,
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

  CircleAvatar providerImageWidget(BuildContext context) {
    return CircleAvatar(
      radius: 35.r,
      backgroundColor: KColors.greenColor,
      backgroundImage:
      HomeCubit.get(context).lastAppointmentData.provider.photo == null
          ? null
          : NetworkImage(
          HomeCubit.get(context).lastAppointmentData.provider.photo!),
    );
  }

  Row popularProviderTextWidget(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          KString.homePopularImage,
        ),
        SizedBox(
          width: 8.w,
        ),
        Text(
          KString.homePopularText,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 15.sp,
            color: KColors.blackColorWithNotOpacity,
          ),
        ),
        const Spacer(),
        InkWell(
          onTap: () {},
          child: Text(
            KString.homeSeeAllText,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontSize: 12.sp,
              color: KColors.blackColorWithNotOpacity,
            ),
          ),
        ),
      ],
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
