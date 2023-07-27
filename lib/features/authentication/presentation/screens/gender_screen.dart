import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/authentication/presentation/Widgets/button.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/features/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Widgets/app_bar_authentication.dart';

class GenderScreen extends StatelessWidget {
  final NetworkInfo networkInfo;

  GenderScreen({super.key}) : networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: const AppBarAuthentication(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: MediaQueryValues(context).height * .07),
                  title(context),
                  SizedBox(height: MediaQueryValues(context).height * .11),
                  genderType(context),
                  SizedBox(
                    height: MediaQueryValues(context).height * .37,
                  ),
                ],
              ),
            ),
            buttonRegister(context),
          ],
        ),
      ),
    );
  }

  Text title(BuildContext context) {
    return Text(
      AppStrings.genderTitle,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: MediaQueryValues(context).height > 500 ? 26.sp : 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Widget genderType(context) {
    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnSetGenderZeroOrOneState ||
            current is OnSetGenderZeroOrOneLoadingState) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        return Row(
          children: [
            SizedBox(width: MediaQueryValues(context).width * .08),
            Expanded(
              flex: 12,
              child: genderShapeWidget(context, true),
            ),
            SizedBox(width: MediaQueryValues(context).width * .08),
            Expanded(
              flex: 12,
              child: genderShapeWidget(context, false),
            ),
            SizedBox(width: MediaQueryValues(context).width * .08),
          ],
        );
      },
    );
  }

  GestureDetector genderShapeWidget(BuildContext context, bool isMale) {
    return GestureDetector(
      onTap: () {
        if (isMale) {
          AuthenticationCubit.get(context).setGenderZeroOrOne("1");
        } else if (!isMale) {
          AuthenticationCubit.get(context).setGenderZeroOrOne("0");
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 16.w),
        decoration: BoxDecoration(
          color: (AuthenticationCubit.get(context).gender == "1" && isMale) ||
                  (AuthenticationCubit.get(context).gender == "0" && !isMale)
              ? KColors.genderMaleOrFemaleSelectColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 103.r,
              width: 103.r,
              decoration: BoxDecoration(
                color: KColors.blackColor.withOpacity(.6),
                image: DecorationImage(
                  image: AssetImage(isMale
                      ? ImageAsset.maleGenderImage
                      : ImageAsset.femaleGenderImage),
                  fit: BoxFit.contain,
                ),
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(height: MediaQueryValues(context).height * .06),
            FittedBox(
                child: text(context,
                    isMale ? AppStrings.maleGender : AppStrings.femaleGender)),
          ],
        ),
      ),
    );
  }

  Text text(BuildContext context, String txt) {
    return Text(
      txt,
      style: Theme.of(context).textTheme.displayMedium!.copyWith(
            color: KColors.blackColorMediumSize,
            fontSize: MediaQueryValues(context).height > 500 ? 20.sp : 15.sp,
          ),
    );
  }

  BlocConsumer<AuthenticationCubit, AuthenticationState> buttonRegister(
      BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationState>(
      buildWhen: (previous, current) {
        if (current is OnLoadingGenderState ||
            current is OnGenderErrorState ||
            current is OnGenderSuccessState ||
            current is OnGenderCatchErrorState) {
          return true;
        } else {
          return false;
        }
      },
      listener: (context, state) async {
        if (state is OnGenderErrorState) {
          KConstant.errorAlertDialog(context, ImageAsset.errorImage,
              AppStrings.errorText, state.errorMessage);
        } else if (state is OnGenderSuccessState) {
          KConstant.navigateReplacementToNextScreen(
              context,
              VerificationScreen(
                name: AuthenticationCubit.get(context)
                    .firstNameEditingControllerRegister
                    .text,
                email: AuthenticationCubit.get(context)
                    .emailEditingControllerRegister
                    .text,
                register: true,
              ));
        } else if (state is OnGenderCatchErrorState) {
          KConstant.errorAlertDialog(
              context, ImageAsset.errorImage, AppStrings.error404Text, null);
        }
      },
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding:
                EdgeInsets.only(bottom: MediaQueryValues(context).height * .02),
            child: Button(
              state: state is OnLoadingGenderState
                  ? AppStrings.onLoadingState
                  : AppStrings.notOnLoadingState,
              child: const Text(
                AppStrings.textRegister,
              ),
              onPressed: () async {
                if (await networkInfo.isOnline) {
                  if(state is! OnLoadingGenderState) {
                    if (context.mounted) {
                      if (AuthenticationCubit
                          .get(context)
                          .gender == null) {
                        KConstant.toast(AppStrings.genderChoose);
                        return;
                      }
                      AuthenticationCubit.get(context).setGenderMaleOrFemale();
                    } else {
                      return;
                    }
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
              },
            ),
          ),
        );
      },
    );
  }
}
