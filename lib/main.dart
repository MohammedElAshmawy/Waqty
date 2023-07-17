import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/app.dart';
import 'package:wqty/core/services/cache_helper.dart';

import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/services/location.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/features/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/presentation/controller/observer.dart';


Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
   await CacheHelper.init();
  ServicesLocator().init();
  print(CacheHelper.getStringDataFromShared("token"));
  print(CacheHelper.getStringDataFromShared("name"));
  print(CacheHelper.getStringDataFromShared("image"));
  await YourLocation.getLocation();
   await KConstant.getLocationFromCoordinates(
       CacheHelper.getDoubleDataFromShared("latitude")??0,
       CacheHelper.getDoubleDataFromShared("longitude")??0);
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