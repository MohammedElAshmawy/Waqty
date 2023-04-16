import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/controller/state/home_state.dart';
import 'package:wqty/home/presentation/screens/providers_screen.dart';

class SubCategoriesScreen extends StatelessWidget {

  const SubCategoriesScreen({ Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          KString.subCategoryTitle,
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 20,
                color: KColors.blackColor,
              ),
          // style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              buildSearchWidget(context),
              SizedBox(
                height: 20,
              ),
              Text(
                KString.subCategoryMajorText,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 20,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              SizedBox(
                height: 20,
              ),
              BlocConsumer<HomeCubit, HomeState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is OnGetSubCategoriesLoadingState) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: KColors.blackColor,
                      ),
                    );
                  } else {
                    return ListView.separated(
                      scrollDirection: Axis.vertical,
                      physics: BouncingScrollPhysics(),
                      shrinkWrap: true,
                      separatorBuilder: (context, index) {
                        return Divider(
                          color: Colors.grey.withOpacity(.4),
                        );
                      },
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: ()async{
                            HomeCubit.get(context).getProviders(HomeCubit.get(context).dataOfAllSubCategories.subCategories[index].id);
                            KConstant.navigateToNextScreen(context, ProvidersScreen(
                              majorName: HomeCubit.get(context).dataOfAllSubCategories.subCategories[index].title,
                            ));
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset("assets/images/category.png"),
                              SizedBox(
                                width: 10,
                              ),
                              Text(HomeCubit.get(context)
                                  .dataOfAllSubCategories
                                  .subCategories[index]
                                  .title),
                              Spacer(),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 20,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        );
                      },
                      itemCount: HomeCubit.get(context)
                          .dataOfAllSubCategories
                          .subCategories
                          .length,
                    );
                  }
                },
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                KString.subCategoryOtherMajorText,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      fontSize: 20,
                      color: KColors.blackColorWithNotOpacity,
                    ),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/coming_soon.png"),
                  SizedBox(
                    width: 10,
                  ),
                  Text(KString.subCategoryComingSoonText),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 20,
                    color: Colors.black,
                  ),
                ],
              ),
              Divider(
                color: Colors.grey.withOpacity(.4),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSearchWidget(context) {
    return Form(
      // key: gl,
      child: TextFormField(
        textInputAction: TextInputAction.done,
        // controller: tx,
        cursorColor: Colors.black45,
        textAlign: TextAlign.start,
        enableSuggestions: true,
        keyboardType: TextInputType.text,
        style: Theme.of(context).textTheme.headline4,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search),
          suffixIcon: IconButton(
            icon: Icon(Icons.filter_1_outlined),
            onPressed: () async {
              // await showButtonSheetFun(context);
            },
          ),
          hintText: "Search ",
          hintStyle: Theme.of(context).textTheme.headline4,
          contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
          filled: true,
          fillColor: KColors.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: KColors.greyOfWhite,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }
}
