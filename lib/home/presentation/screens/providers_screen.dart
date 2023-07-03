import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/provider.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/search_screen.dart';
import 'package:wqty/home/presentation/widgets/provider_design.dart';
import 'package:wqty/home/presentation/widgets/search_by_name.dart';

class ProvidersScreen extends StatelessWidget {
  final String majorName;

  const ProvidersScreen({required this.majorName, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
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
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // popularMajor(context),
            SizedBox(height: 25.h),
            buildSearchWidget(context),
            SizedBox(height: 10.h),
            Expanded(child: showProviders()),
          ],
        ),
      ),
    );
  }

  Widget buildSearchWidget(context) {
    return GestureDetector(
      onTap: () {
        KConstant.navigateToNextScreen(context, const SearchScreen());
      },
      child: const SearchByNameOrCategory(
        isSearch: false,
        nameForName: true,
      ),
    );
  }

  BlocConsumer<HomeCubit, HomeState> showProviders() {
    return BlocConsumer<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        if (current is OnGetProvidersLoadingState ||
            current is OnGetProvidersErrorState ||
            current is OnGetProvidersSuccessState ||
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
        List<Provider> providers = HomeCubit.get(context).allProviders;
        if (state is OnGetProvidersLoadingState) {
          return Center(
              child: CircularProgressIndicator(
            color: KColors.blackColor,
          ));
        } else if (state is OnGetProvidersErrorState) {
          return const Text("No Providers Yet! You must be login ");
        } else if (providers.isEmpty) {
          return const Text("No Providers Yet");
        } else {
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

// Row popularMajor(BuildContext context) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.start,
//     children: [
//       Image.asset(
//         KString.popularImage,
//       ),
//       SizedBox(
//         width: KSize.getProportionateScreenWidth(10),
//       ),
//       SizedBox(
//         width: KSize.screenWidth * .5,
//         child: FittedBox(
//           child: Text(
//             KString.homePopularText + majorName,
//             style: Theme.of(context).textTheme.headlineLarge!.copyWith(
//                   fontSize: KSize.screenWidth > 400
//                       ? 24
//                       : KSize.getProportionateScreenWidth(24),
//                   color: KColors.blackColorWithNotOpacity,
//                 ),
//           ),
//         ),
//       ),
//     ],
//   );
// }
}
