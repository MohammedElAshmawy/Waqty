import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        leading: IconButton(
          icon: const Icon(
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
        padding: EdgeInsets.symmetric(
            horizontal: KSize.getProportionateScreenWidth(24)),
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: KSize.getProportionateScreenHeight(20),
              ),
              SearchByNameOrCategory(
                  ///
                  nameForName: true,
                  textController: HomeCubit.get(context).searchTextController,
                  globalKey: HomeCubit.get(context).searchGlobalKey,
                  isSearch: true,
                  onSubmitted: (String? value) {
                    HomeCubit.get(context).search();
                  }),
              SizedBox(
                height: KSize.getProportionateScreenHeight(20),
              ),
              providerSearchedWidget()
            ],
          ),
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
          return (HomeCubit.get(context).searchTextController.text.isEmpty ||
                  HomeCubit.get(context).searchProviders.isEmpty)
              ? noItemWidget()
              : state is OnSearchLoadingState
                  ? onLoadingWidget()
                  : searchDataWidget(providers, context);
        });
  }

  SizedBox searchDataWidget(List<Provider> providers, BuildContext context) {
    return SizedBox(
      height: KSize.screenHeight - KSize.getProportionateScreenHeight(210),
      child: Scrollbar(
        thickness: 7,
        child: ListView.separated(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return ProviderDesign(provider: providers[index]);
          },
          separatorBuilder: (context, index) {
            return SizedBox(
              height: KSize.getProportionateScreenHeight(15),
            );
          },
          itemCount: HomeCubit.get(context).searchProviders.length,
        ),
      ),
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

  Container noItemWidget() {
    return Container(
      height: KSize.getProportionateScreenHeight(200),
      alignment: Alignment.bottomCenter,
      child: const Text("Not Item"),
    );
  }
}
