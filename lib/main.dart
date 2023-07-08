import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wqty/Authentication/presentation/Screens/gender_screen.dart';
import 'package:wqty/authentication/presentation/Screens/forget_password_screen.dart';
import 'package:wqty/authentication/presentation/Screens/register_screen.dart';
import 'package:wqty/authentication/presentation/Screens/sign_in_screen.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/controller/observer.dart';
import 'package:wqty/authentication/presentation/screens/boarding_screen.dart';
import 'package:wqty/authentication/presentation/screens/on_boarding_screen.dart';
import 'package:wqty/authentication/presentation/screens/reset_password_screen.dart';
import 'package:wqty/authentication/presentation/screens/splash_screen.dart';
import 'package:wqty/authentication/presentation/screens/verification_screen.dart';
import 'package:wqty/core/network/errors_screen/error_screen.dart';
import 'package:wqty/core/services/check_network.dart';
import 'package:wqty/core/services/location.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/theme_data/theme_data_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';

import 'package:wqty/home/presentation/controller/cuibit/bottom_nav_bar_cubit.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/screens/bottom_navigation_screen.dart';
import 'package:wqty/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/schedule/presentation/controller/cuibit/schedule_cubit.dart';
import 'package:wqty/setting/presentation/controller/setting_cubit.dart';
import 'package:wqty/setting/presentation/screens/account_info_screen.dart';
import 'package:wqty/setting/presentation/screens/change_password.dart';
import 'package:wqty/ss.dart';


Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();

   await ServicesLocator().init();
   await getIt.isReady<SharedPreferences>();
   await YourLocation.getLocation();
   await KConstant.getLocationFromCoordinates(
       await KConstant.getDataFromShared(key:"latitude")??0,
       await KConstant.getDataFromShared(key:"longitude")??0);
   connectivity.initialise();


  // runApp(MyApp());
  // runApp(
  //     DevicePreview(
  //       enabled: !kReleaseMode,
  //       builder: (context) => MyApp(),
  //     ),
  // );
  // print(KConstant.userToken.isEmpty);
  // print("hello111111");
  // ProviderTimesUseCase(getIt()).call(ProviderTimesParameter(providerId: 7,date: "2023-3-29")).then((value) =>
  //     value.fold((l) {
  //   print(l.message);
  // }, (r) {
  //       if(r.data.day.morning !=null){
  //         print(r.data.day.morning![0].slotId);
  //       }
  //
  // }));
  // AddAppointmentUseCase(getIt())
  //     .call(AddAppointmentParameter(typeOfRequest: 0, providerId: 7,
  //     date: "2023-03-21", time:"10:02" , slotId: "1", examinationType: 1))
  //     .then((value) => value.fold((l) {
  //       print(111);
  //           print(l.message);
  //         }, (r) {
  //       print(222);
  //       print(r.message);
  //         }));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // KSize.screenHeight;
    // KSize.screenWidth;
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthenticationCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<BottomNavBarCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<HomeCubit>(
          create: (BuildContext context) => getIt()..getCategories()..lastAppointment()..getPopularProviders(),
        ),
        BlocProvider<ScheduleCubit>(
          create: (BuildContext context) => getIt()..getAllSchedules(),
        ),
        BlocProvider<NearbyCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<SettingCubit>(
          create: (BuildContext context) => getIt(),
        ),
      ],
      child: ScreenUtilInit(
          designSize: const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
        builder: (context, snapshot) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            // useInheritedMediaQuery: true,
            // locale: DevicePreview.locale(context),
            // builder: DevicePreview.appBuilder,
            title: KString.appName,
            theme: themeData(),

            // home:   RegisterScreen()
            // home:   ss(),
            // home: BoardingScreen(),
            home:  const SplashScreen(),
          );
        }
      ),
    );
  }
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