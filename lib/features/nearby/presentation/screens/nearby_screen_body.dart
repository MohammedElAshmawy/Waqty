import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/features/nearby/presentation/controller/state/nearby_state.dart';
import 'package:wqty/features/nearby/presentation/screens/no_location_found.dart';
import 'package:wqty/features/nearby/presentation/widgets/provider_searched.dart';
import 'package:wqty/features/nearby/presentation/widgets/search_by_location.dart';

import 'package:wqty/features/nearby/domain/entities/search_Location/provider.dart';

class NearbyScreen extends StatelessWidget {
  const NearbyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQueryValues(context).height -
          MediaQueryValues(context).topPadding -
          kToolbarHeight -
          AppBar().preferredSize.height -
          MediaQueryValues(context).bottomPadding,
      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
        vertical: 8.h,
      ),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageAsset.nearByImage),
          fit: BoxFit.cover,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            searchLocation(context),
            SizedBox(height: MediaQueryValues(context).height*.42,),
            providersSearched(context),
            SizedBox(height: 200.h,),

          ],
        ),
      ),
    );
  }

  Widget providersSearched(context) {
    return BlocConsumer<NearbyCubit, NearbyState>(
      ///
      buildWhen: (previous, current) =>
          current is OnSearchLocationLoadingState ||
          (previous is OnSearchLocationLoadingState &&
              current is OnSearchLocationSuccessState) ||
          (previous is OnSearchLocationLoadingState &&
              current is OnSearchLocationErrorState),
      listener: (context, state) {
        if(state is OnSearchLocationCatchErrorState ||
            state is OnSearchLocationErrorState
        ){
          KConstant.errorAlertDialog(context,ImageAsset.noTimesImage,AppStrings.cantFindPlaceText,AppStrings.searchNotFoundText1+AppStrings.noPlaceText1);
        }

      },
      builder: (context, state) {
        if (NearbyCubit.get(context).searchTextController.text.isEmpty) {
          return Container();
        } else if (state is OnSearchLocationLoadingState) {
          return circularIndicator();
        } else if(state is OnSearchLocationSuccessState){
          return providers(context);
        }else{
          return Container();
        }
      }
    );
  }

  Align circularIndicator() {
    return Align(
      heightFactor: 8,
      alignment: Alignment.topCenter,
      child: CircularProgressIndicator(
        color: KColors.blackColorMediumSize,
      ),
    );
  }

  SizedBox providers(BuildContext context) {
    return SizedBox(
      height: 170.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        separatorBuilder: (context, index) {
          return  SizedBox(
            width: 12.w,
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

  Widget searchLocation(BuildContext context) {
    return BlocBuilder<NearbyCubit, NearbyState>(
      buildWhen: (previous, current) => current is OnSearchLocationLoadingState,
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
