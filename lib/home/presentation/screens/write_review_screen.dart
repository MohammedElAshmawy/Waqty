import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/provider_details_screen.dart';
import 'package:wqty/home/presentation/widgets/button.dart';

class WriteReviewScreen extends StatelessWidget {
  const WriteReviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 20,
              ),
              Container(
                height: 90,
                width: 90,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage("assets/images/doctor.png"),
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                HomeCubit.get(context).providerDetails.name,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 18,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              SizedBox(height: 5),
              Text(
                HomeCubit.get(context).providerDetails.specialist!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 14,
                      color: KColors.writeReviewColor,
                    ),
              ),
              SizedBox(height: 10),
              Form(
                key: HomeCubit.get(context).writeReviewGlobalKey,
                child: TextFormField(
                  maxLines: 5,
                  controller: HomeCubit.get(context).writeReviewController,
                  style: Theme.of(context).textTheme.subtitle2!.copyWith(
                        fontSize: 18,
                        color: KColors.blackColor,
                      ),
                  validator: (String? value){
                    if (value!.isEmpty) {
                      return "Enter Review";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    counterText: "",
                    hintText: KString.writeReviewsHintControllerText,
                    hintStyle: Theme.of(context).textTheme.headline1!.copyWith(
                          fontSize: 12,
                          color: KColors.greyColorWithNotOpacityThink,
                        ),

                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    fillColor: KColors.whiteColor,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: KColors.greyOfWhite,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: KColors.greyOfWhite,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                KString.writeReviewsRecommendText,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 15,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      HomeCubit.get(context).changeRecommendedYesOrNot(1);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BlocConsumer<HomeCubit, HomeState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            return Container(
                              child:
                                  HomeCubit.get(context).recommendedOrNot == 1
                                      ? Icon(
                                          Icons.check_circle,
                                          size: 30,
                                          color: Colors.greenAccent,
                                        )
                                      : Icon(
                                          Icons.circle_outlined,
                                          size: 30,
                                          color: Colors.grey.withOpacity(.5),
                                        ),
                            );
                          },
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          KString.writeReviewsYesText,
                          style:
                              Theme.of(context).textTheme.headline1!.copyWith(
                                    fontSize: 14,
                                    color: KColors.blackColorWithNotOpacity,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  InkWell(
                    onTap: () {
                      HomeCubit.get(context).changeRecommendedYesOrNot(0);
                    },
                    child: Row(
                      children: [
                        BlocConsumer<HomeCubit, HomeState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            return Container(
                              child:
                                  HomeCubit.get(context).recommendedOrNot == 0
                                      ? Icon(
                                          Icons.check_circle,
                                          size: 30,
                                          color: Colors.greenAccent,
                                        )
                                      : Icon(
                                          Icons.circle_outlined,
                                          size: 30,
                                          color: Colors.grey.withOpacity(.5),
                                        ),
                            );
                          },
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          KString.writeReviewsNoText,
                          style:
                              Theme.of(context).textTheme.headline1!.copyWith(
                                    fontSize: 14,
                                    color: KColors.blackColorWithNotOpacity,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                KString.writeReviewsRateText,
                style: Theme.of(context).textTheme.headline1!.copyWith(
                      fontSize: 15,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: rating(context),
              ),
              SizedBox(
                height: 20,
              ),
              ButtonHome(
                  state: "",
                  child: Text(KString.writeReviewsButtonText),
                  onPressed: () async{
                    if (!HomeCubit.get(context)
                        .writeReviewGlobalKey
                        .currentState!
                        .validate()) {
                      return;
                    }
                    FocusScope.of(context).unfocus();
                    HomeCubit.get(context).writeReviewGlobalKey.currentState!.save;
                    ///add toast review is send
                    await HomeCubit.get(context).addReview(HomeCubit.get(context).providerDetails.id);
                   await HomeCubit.get(context).getProviderDetails(HomeCubit.get(context).providerDetails.id);
                    Navigator.pop(context);
                    HomeCubit.get(context).writeReviewController.clear();
                  }),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget rating(context) {
    return RatingBar.builder(
      initialRating: 0,
      minRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: false,
      itemCount: 5,
      itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
      itemBuilder: (context, _) => Icon(
        Icons.star,
        color: Colors.amber,
      ),
      onRatingUpdate: (rating) {
        ///
        HomeCubit.get(context).changeRate(rating.toInt());
      },
    );
  }
}
