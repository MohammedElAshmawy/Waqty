
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wqty/config/theme/themes/app_white_theme.dart';
import 'package:wqty/core/services/services_locator.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/features/authentication/presentation/screens/splash_screen.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';

class WaqtyApp extends StatelessWidget {
  const WaqtyApp({super.key});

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
              title: KString.appName,
              theme: themeData(),
              home:  const SplashScreen(),
            );
          }
      ),
    );
  }
}