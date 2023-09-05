import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toast/toast.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/widgets/text_field.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/home/presentation/controller/state/home_state.dart';
import 'package:wqty/features/home/presentation/screens/appointment_approved_screen.dart';
import 'package:wqty/features/home/presentation/widgets/button.dart';
import 'package:wqty/features/home/presentation/widgets/empty_app_bar.dart';


class AppointmentConfirmation extends StatelessWidget {
  final NetworkInfo networkInfo;
  final int? newAppointmentID;
   AppointmentConfirmation({this.newAppointmentID,super.key}) :networkInfo = getIt();

  @override
  Widget build(BuildContext context) {
    ToastContext().init(context);
    return Scaffold(
      backgroundColor: KColors.backgroundColor,
      appBar: EmptyAppBar(
        child: Text(
          AppStrings.confirmAppointmentConfirmation,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 20.sp,
                color: KColors.blackColorMediumSize,
              ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 26.w),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 35.h,),
                  providerImageWidget(context),
                  SizedBox(height: 25.h,),
                  providerNameWidget(context),
                  SizedBox(height: 10.h,),
                  providerMajorWidget(context),
                  SizedBox(height: 30.h,),
                  checkBoxBookForAnother(context),
                  nameTextFieldForOther(),
                  phoneTextFieldForOther(),
                  genderDropdownButton(),
                  makeDividerWidget(),
                  ageTextFieldForOther(),
                  SizedBox(height: 15.h,),
                  bookingDetailsWidget(context),
                  SizedBox(height: 20.h,),
                  bookingDetailsTimeAndDateWidget(context, true),
                  SizedBox(height: 10.h,),
                  bookingDetailsTimeAndDateWidget(context, false),
                  SizedBox(height: 15.h,),
                  appointmentTypeWidget(context),
                  SizedBox(height: 8.h,),
                  appointmentsWidget(context),
                  SizedBox(height: 30.h,),
                  appointmentsAndPrice(
                      context,
                      true,
                      HomeCubit.get(context)
                          .appointmentPrice
                          .toStringAsFixed(0),
                      ""),
                  SizedBox(
                    height: 150.h,
                  ),
                ],
              ),
            ),
            makeAppointmentButtonWidget(context),
          ],
        ),
      ),
    );
  }


  Container providerImageWidget(BuildContext context) {
    return Container(
      height: 90.r,
      width: 90.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: CachedNetworkImage(
          fit: BoxFit.fill,
          imageUrl: HomeCubit.get(context).providerDetails.photo.toString(),
          placeholder: (context, url) => Center(
            child: CircularProgressIndicator(
              color: KColors.blackColorMediumSize,
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: KColors.whiteColor,
          ),
        ),
      ),
    );
  }

  Text providerNameWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.name,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: 20.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Text providerMajorWidget(BuildContext context) {
    return Text(
      HomeCubit.get(context).providerDetails.specialist!,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.resentInColor,
          ),
    );
  }

  Row checkBoxBookForAnother(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) {
            return current is OnChangeBookForMeState;
          },
          builder: (context, state) {
            return Container(
              height: 28,
              width: 28,
              padding: EdgeInsets.symmetric(horizontal: 5.w) ,
              child: Checkbox(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                value: HomeCubit.get(context).bookForAnother,
                activeColor: KColors.greenColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.r),
                ),
                onChanged: (value) {
                  HomeCubit.get(context).changeBookForAnother(value!);
                },
              ),
            );
          },
        ),
        Text(
          AppStrings.confirmAppointmentAnotherOne,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 14.sp,
                color: KColors.blackColorMediumSize,
              ),
        ),
      ],
    );
  }

  Widget nameTextFieldForOther() {
    return BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnChangeBookForMeState;
        },
        builder: (context, state) {
          return HomeCubit.get(context).bookForAnother
              ? Padding(
                padding:  EdgeInsets.symmetric(vertical: 5.r),
                child: TextFieldWidget(
                    formKey: HomeCubit.get(context).nameGlobalKey,
                    controller:
                        HomeCubit.get(context).nameConfirmTextEditingController,
                    enumTextField: EnumTextField.name,
                    isCircularBoarder: false,
                  ),
              )
              : Container();
        });
  }

  Widget phoneTextFieldForOther() {
    return BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnChangeBookForMeState;
        },
        builder: (context, state) {
          return HomeCubit.get(context).bookForAnother
              ? Padding(
            padding:  EdgeInsets.symmetric(vertical: 5.r),
                child: TextFieldWidget(
                    formKey: HomeCubit.get(context).phoneGlobalKey,
                    controller:
                        HomeCubit.get(context).phoneConfirmTextEditingController,
                    enumTextField: EnumTextField.phone,
                    isCircularBoarder: false,
                  ),
              )
              : Container();
        });
  }

  Widget genderDropdownButton() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is OnChangeBookForMeState ||
            current is OnChangeGenderState;
      },
      builder: (context, state) {
        return HomeCubit.get(context).bookForAnother
            ? DropdownButton<String>(
                dropdownColor: KColors.backgroundColor,
                isExpanded: true,
                hint: Text(
                  AppStrings.confirmAppointmentGender,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: 16.sp,
                        color: KColors.resentInColor,
                      ),
                ),
                value: HomeCubit.get(context).gender,
                underline: const SizedBox(),
                icon:  Icon(Icons.arrow_drop_down,size: 20.r,color: KColors.blackColorMediumSize,),
                items: HomeCubit.get(context).genders.map((gender) {
                  return DropdownMenuItem(
                    value: gender,
                    child: Text(
                      gender,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .copyWith(
                            fontSize: 16.sp,
                            color: KColors.blackColorMediumSize,
                          ),
                    ),
                  );
                }).toList(),
                onChanged: (String? value) {
                  HomeCubit.get(context).choseGender(value!);
                })
            : Container();
      },
    );
  }

 Widget makeDividerWidget() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is OnChangeBookForMeState;
      },
      builder: (context, state) {
        return HomeCubit.get(context).bookForAnother
            ? Divider(
          color: KColors.dividerColor,
        )
            : Container();
      },
    );
  }

  Widget ageTextFieldForOther() {
    return BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) {
          return current is OnChangeBookForMeState;
        },
        builder: (context, state) {
          return HomeCubit.get(context).bookForAnother
              ? Padding(
            padding:  EdgeInsets.symmetric(vertical: 5.r),
                child: TextFieldWidget(
                    formKey: HomeCubit.get(context).ageGlobalKey,
                    controller:
                        HomeCubit.get(context).ageConfirmTextEditingController,
                    enumTextField: EnumTextField.age,
                    isCircularBoarder: false,
                  ),
              )
              : Container();
        });
  }

  Text bookingDetailsWidget(BuildContext context) {
    return Text(
      AppStrings.confirmAppointmentBookingDetails,
      textAlign: TextAlign.start,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Row bookingDetailsTimeAndDateWidget(BuildContext context, bool isDate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          isDate
              ? Icons.calendar_month_rounded
              : Icons.access_time_filled_outlined,
          size: 20.r,
          color: KColors.resentInColor,
        ),
        SizedBox(
          width: 8.w,
        ),
        Text(
          isDate
              ? HomeCubit.get(context).appointmentDate!
              : "${HomeCubit.get(context).timeChosenName}-${HomeCubit.get(context).chooseToTime}",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: KColors.resentInColor,
                fontSize: 10.sp,
              ),
        ),
      ],
    );
  }

  Text appointmentTypeWidget(BuildContext context) {
    return Text(
      AppStrings.confirmAppointmentTypes,
      textAlign: TextAlign.start,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontSize: 16.sp,
            color: KColors.blackColorMediumSize,
          ),
    );
  }

  Column appointmentsWidget(BuildContext context) {
    return Column(
      children: HomeCubit.get(context).appointmentData.map((e) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 10.w,
              vertical: 5.h,),
          child: appointmentsAndPrice(context, false,
              double.parse(e.price).toStringAsFixed(0), e.title.toString()),
        );
      }).toList(),
    );
  }

  Row appointmentsAndPrice(
      BuildContext context, bool isAllPrice, String price, String name) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isAllPrice ? AppStrings.confirmAppointmentPrice : name,
          textAlign: TextAlign.start,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontSize: isAllPrice ? 16.sp : 10.sp,
                color: KColors.resentInColor
              ),
        ),
        Text(
           "$price ${AppStrings.confirmAppointmentPriceEGP}",
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            fontSize: isAllPrice ? 16.sp : 10.sp,
                color: KColors.blackColorMediumSize
              ),
        ),
      ],
    );
  }

  Align makeAppointmentButtonWidget(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 30.h),
        child: BlocConsumer<HomeCubit, HomeState>(
          buildWhen: (previous, current) {
            return current is OnAddAppointmentLoadingState ||
                current is OnAddAppointmentErrorState ||
                current is OnAddAppointmentSuccessState||
                current is OnAddAppointmentSuccessState||
                current is OnChangeBookForMeState||
            current is OnAddAppointmentCatchErrorState ;
          },
          listener: (context, state) {
            if (state is OnAddAppointmentSuccessState){
              HomeCubit.get(context).clearAppointmentData();
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AppointmentApprovedScreen(
                            newAppointmentId: newAppointmentID,
                            appointmentId: state.appointmentId,
                          )),
                  (route) => route.isFirst);
            } else if(state is OnAddAppointmentErrorState ) {
              KConstant.errorAlertDialog(context,ImageAsset.errorImage,AppStrings.errorText,state.message);
            }else if(state is OnAddAppointmentCatchErrorState ) {
              KConstant.errorAlertDialog(context,ImageAsset.errorImage,AppStrings.error404Text,null);
            }
          },
          builder: (context, state) {
            return ButtonHome(
              state: state is OnAddAppointmentLoadingState
                  ? AppStrings.onLoadingState
                  : AppStrings.notOnLoadingState,
              child: const Text(AppStrings.makeAppointmentButtonText),
              onPressed: ()async {
                if(await networkInfo.isOnline){
                  if(context.mounted){
                    if (HomeCubit.get(context).bookForAnother &&
                        (!HomeCubit.get(context).nameGlobalKey.currentState!.validate() ||
                            !HomeCubit.get(context).phoneGlobalKey.currentState!.validate() ||
                            !HomeCubit.get(context).ageGlobalKey.currentState!.validate() ||
                            HomeCubit.get(context).gender == null)){
                      if (HomeCubit.get(context).gender == null &&
                          (HomeCubit.get(context).nameGlobalKey.currentState!.validate() &&
                              HomeCubit.get(context).phoneGlobalKey.currentState!.validate() &&
                              HomeCubit.get(context).ageGlobalKey.currentState!.validate())) {
                        KConstant.toast(AppStrings.confirmAppointmentChooseGender);
                      }
                      return;
                    } else if (HomeCubit.get(context).bookForAnother &&
                        (HomeCubit.get(context).nameGlobalKey.currentState!.validate() ||
                            HomeCubit.get(context).phoneGlobalKey.currentState!.validate() ||
                            HomeCubit.get(context).ageGlobalKey.currentState!.validate() ||
                            HomeCubit.get(context).gender != null)) {
                      FocusScope.of(context).unfocus();
                      HomeCubit.get(context).nameGlobalKey.currentState!.save;
                      HomeCubit.get(context).phoneGlobalKey.currentState!.save;
                      HomeCubit.get(context).ageGlobalKey.currentState!.save;
                      HomeCubit.get(context).confirmAppointment();

                    } else if (!HomeCubit.get(context).bookForAnother) {
                      HomeCubit.get(context).confirmAppointment();
                    }

                  }
                  else{
                    return;
                  }
                }else{
                  if(context.mounted){
                    KConstant.errorAlertDialog(context, ImageAsset.networkErrorImage,
                        AppStrings.netWorkErrorText, null);
                  }else{
                    return;
                  }
                }
              },
            );
          },
        ),
      ),
    );
  }
}
