import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/widgets/provider_design.dart';
import 'package:wqty/home/presentation/widgets/search_by_name.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: KColors.backgroundColor,
        surfaceTintColor: KColors.backgroundColor,
        shadowColor: KColors.backgroundColor,
        leading: IconButton(
          icon:  Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18.r,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          KString.homeSearch,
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
                ///
                nameForName: true,
                textController: HomeCubit.get(context).searchTextController,
                globalKey: HomeCubit.get(context).searchGlobalKey,
                isSearch: true,
                onSubmitted: (String? value) {
                  HomeCubit.get(context).search();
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
              current is OnSearchSuccessState;
        },
        listener: (context, state) {},
        builder: (context, state) {
          List<Provider> providers = HomeCubit.get(context).searchProviders;
          return HomeCubit.get(context).searchProviders.isEmpty?
          Center(child: noProviderSearchedWidget(context))
              :
            (HomeCubit.get(context).searchTextController.text.isEmpty )
              ? Container()
              : state is OnSearchLoadingState
                  ? Center(child: onLoadingWidget())
                  : searchDataWidget(providers, context);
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

  Container onLoadingWidget() {
    return Container(
      height: KSize.getProportionateScreenHeight(200),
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
        Flexible(child: Image.asset(KString.noScheduleImage)),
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
              textSpanWidget(KString.searchNotFoundText1, KColors.errorColor),
              textSpanWidget(KString.searchNotFoundText2, null),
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

  Container noItemWidget() {
    return Container(
      height: KSize.getProportionateScreenHeight(200),
      alignment: Alignment.bottomCenter,
      child: const Text("Not Item"),
    );
  }
}
