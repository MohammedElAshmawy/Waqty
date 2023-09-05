import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/app.dart';
import 'package:wqty/core/services/cache_helper.dart';

import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/services/location.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/presentation/controller/observer.dart';


Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await ServicesLocator.init();
   await CacheHelper.init();
   // await CacheHelper.sharedPreferences.clear();
  print(CacheHelper.getStringDataFromShared("Token"));
  print(CacheHelper.getStringDataFromShared("Name"));
  print(CacheHelper.getStringDataFromShared("Image"));

  await YourLocation.getLocation();
   await KConstant.getLocationFromCoordinates(
       CacheHelper.getDoubleDataFromShared(AppStrings.saveLatitudeToShared)??0,
       CacheHelper.getDoubleDataFromShared(AppStrings.saveLongitudeToShared)??0);
   connectivity.initialise();

  runApp(const WaqtyApp());
}


/*
* last and fist name between them space in register
*button
*time in last appointment should be edited
*  270 min height
*
*
* dialoge to you should be login
* */




//token
//
