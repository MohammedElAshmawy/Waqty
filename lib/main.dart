
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/authentication/presentation/controller/observer.dart';
import 'package:wqty/authentication/presentation/screens/on_boarding_screen.dart';
import 'package:wqty/authentication/presentation/screens/splash_screen.dart';
import 'package:wqty/core/services/services_Locator.dart';
import 'package:wqty/core/theme/theme_data/theme_data_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:device_preview/device_preview.dart';

import 'package:wqty/home/presentation/controller/cuibit/bottom_nav_bar_cubit.dart';
import 'package:wqty/home/presentation/controller/cuibit/home_cubit.dart';
import 'package:wqty/home/presentation/screens/bottomNavigation_screen.dart';
import 'package:wqty/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/nearby/presentation/screens/nearby_screen.dart';
import 'package:wqty/sss.dart';

void main() async {

  //  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();

  ServicesLocator().init();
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

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthenticationCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<BottomNavBarCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<HomeCubit>(
          ///
          create: (BuildContext context) => getIt()..getCategories(),
        ),
        BlocProvider<NearbyCubit>(
          create: (BuildContext context) => getIt(),
        ),

      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        // designSize:   Size( MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (BuildContext context, Widget? child) {
          return  MaterialApp(
            debugShowCheckedModeBanner: false,
            // useInheritedMediaQuery: true,
            // locale: DevicePreview.locale(context),
            // builder: DevicePreview.appBuilder,
            title: KString.appName,
            theme: themeData(),
            home: OnBoardingScreen(),
            // home: tee(),
            // home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
