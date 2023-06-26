import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/nearby/presentation/controller/state/nearby_state.dart';
import 'package:wqty/nearby/presentation/widgets/provider_searched.dart';
import 'package:wqty/nearby/presentation/widgets/search_by_location.dart';

import 'package:wqty/nearby/domain/entities/search_Location/provider.dart';

class NearbyScreen extends StatelessWidget {
  const NearbyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  kToolbarHeight -
                  AppBar().preferredSize.height -
                  MediaQuery.of(context).padding.bottom,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(KString.nearByImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    searchLocation(context),
                    const Spacer(),
                    providersSearched(context),
                  ],
                ),
              ),
            ),
          ],
        ));
  }

  Widget providersSearched(context) {
    return BlocConsumer<NearbyCubit, NearbyState>(
      buildWhen: (previous, current) =>
          current is OnSearchLocationLoadingState ||
          (previous is OnSearchLocationLoadingState &&
              current is OnSearchLocationSuccessState) ||
          (previous is OnSearchLocationLoadingState &&
              current is OnSearchLocationErrorState),
      listener: (context, state) {},
      builder: (context, state) {
        return NearbyCubit.get(context).searchTextController.text.isEmpty
            ? Container()
            : state is OnSearchLocationLoadingState
                ? circularIndicator()
                : NearbyCubit.get(context).searchLocationProviders.isEmpty
                    ? noItem()
                    : providers(context);
      },
    );
  }

  Align circularIndicator() {
    return Align(
      heightFactor: 8,
      alignment: Alignment.topCenter,
      child: CircularProgressIndicator(
        color: KColors.blackColorWithNotOpacity,
      ),
    );
  }

  SizedBox providers(BuildContext context) {
    return SizedBox(
      height: 300,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return const SizedBox(
            width: 10,
          );
        },
        itemBuilder: (context, index) {
          Provider item =
              NearbyCubit.get(context).searchLocationProviders[index];
          return ProviderSearched(item);
        },
        itemCount: NearbyCubit.get(context).searchLocationProviders.length,
      ),
    );
  }

  ///To-Do
  SizedBox noItem() {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Container(
          height: 50,
          width: 300,
          color: Colors.white,
          alignment: Alignment.topCenter,
          child: const Text(
            "Not Item",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget searchLocation(BuildContext context) {
    return BlocConsumer<NearbyCubit, NearbyState>(
      buildWhen: (previous, current) => current is OnSearchLocationLoadingState,
      listener: (context, state) {},
      builder: (context, state) {
        return SearchByLocation(
            textController: NearbyCubit.get(context).searchTextController,
            globalKey: NearbyCubit.get(context).searchGlobalKey,
            onSubmitted: (String? value) {
              NearbyCubit.get(context).searchLocation();
            });
      },
    );
  }
}
