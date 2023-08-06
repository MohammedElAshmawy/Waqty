import 'package:http/http.dart' as http;

import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/app_interceptor.dart';
import 'package:wqty/core/api/http_consumer.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/features/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/features/authentication/data/repository/authentication_repository.dart';
import 'package:wqty/features/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/features/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/features/authentication/presentation/controller/authentication_cubit.dart';
import 'package:wqty/features/home/data/data_source/home_local_data_source.dart';
import 'package:wqty/features/home/data/data_source/home_remote_data_source.dart';
import 'package:wqty/features/home/data/repository/home_repository.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';
import 'package:wqty/features/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/categories_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/last_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/popular_provider_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/provider_details_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/providers_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/search_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/sub_categories_use_case.dart';
import 'package:wqty/features/home/presentation/controller/cubit/bottom_nav_bar_cubit.dart';
import 'package:wqty/features/home/presentation/controller/cubit/home_cubit.dart';
import 'package:wqty/features/nearby/data/data_source/nearby_remote_data_source.dart';
import 'package:wqty/features/nearby/data/repository/nearby_repository.dart';
import 'package:wqty/features/nearby/domain/repository/base_nearby_repository.dart';
import 'package:wqty/features/nearby/domain/use_cases/search_Location_use_case.dart';
import 'package:wqty/features/nearby/presentation/controller/cubit/nearby_cubit.dart';
import 'package:wqty/features/schedule/data/data_source/schedule_data_source.dart';
import 'package:wqty/features/schedule/data/data_source/schedule_local_data_source.dart';
import 'package:wqty/features/schedule/data/repository/schedule_repository.dart';
import 'package:wqty/features/schedule/domain/repository/base_schedule_repository.dart';
import 'package:wqty/features/schedule/domain/use_cases/cancel_schedule_use_case.dart';
import 'package:wqty/features/schedule/domain/use_cases/get_all_schedules_use_case.dart';
import 'package:wqty/features/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';
import 'package:wqty/features/schedule/presentation/controller/cubit/schedule_cubit.dart';
import 'package:wqty/features/setting/data/data_source/setting_remote_data_sourece.dart';
import 'package:wqty/features/setting/data/repository/setting_repository.dart';
import 'package:wqty/features/setting/domain/repository/base_setting_repository.dart';
import 'package:wqty/features/setting/domain/use_cases/account_information_use_case.dart';
import 'package:wqty/features/setting/domain/use_cases/get_review_data_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/send_feedback_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/update_password_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/update_profile_use_case.dart';
import 'package:wqty/features/setting/presentation/controller/setting_cubit.dart';

final getIt = GetIt.instance;

class ServicesLocator {

  static Future<void> init()async{
    ///

    getIt.registerFactory<HomeCubit>(
            () => HomeCubit(getIt(),getIt(),getIt(),getIt(),getIt(),getIt(),getIt(),getIt(),getIt(),getIt()));
    getIt.registerFactory<BottomNavBarCubit>(
            () => BottomNavBarCubit());
    getIt.registerFactory<ScheduleCubit>(
            () => ScheduleCubit(getIt(),getIt(),getIt()));
    getIt.registerFactory<NearbyCubit>(
            () => NearbyCubit(getIt()));
    getIt.registerFactory<SettingCubit>(() => SettingCubit(getIt(),getIt(),getIt(),getIt(),getIt()));

///
    getIt.registerLazySingleton<BaseAuthenticationDataSource>(
        () => AuthenticationDataSource(apiConsumer: getIt()));
    getIt.registerLazySingleton<ApiConsumer>(() => HttpConsumer(getIt()));
    getIt.registerLazySingleton(() => http.Client());



    getIt.registerLazySingleton<BaseHomeRemoteDataSource>(
        () => HomeRemoteDataSource(apiConsumer: getIt()));
    getIt.registerLazySingleton<BaseHomeLocalDataSource>(
            () => HomeLocalDataSource());
    getIt.registerLazySingleton<BaseScheduleDataSource>(
            () => ScheduleDataSource(apiConsumer:getIt()));
    getIt.registerLazySingleton<BaseScheduleLocalDataSource>(
            () => ScheduleLocalDataSource());
    getIt.registerLazySingleton<BaseNearbyDataSource>(
            () => NearbyDataSource(apiConsumer:getIt()));
    getIt.registerLazySingleton<BaseSettingRemoteDataSource>(
        () => SettingRemoteDataSource(apiConsumer: getIt()));

    ///
    getIt.registerLazySingleton<BaseAuthenticationRepository>(
        () => AuthenticationRepository(getIt()));
    getIt.registerLazySingleton<BaseHomeRepository>(() => HomeRepository(
        networkInfo: getIt(),
        baseHomeRemoteDataSource: getIt(),
        baseHomeLocalDataSource: getIt()));
    getIt.registerLazySingleton<BaseScheduleRepository>(
            () => ScheduleRepository(networkInfo:getIt(),baseScheduleDataSource:getIt(),baseScheduleLocalDataSource:getIt()));

    getIt.registerLazySingleton<BaseNearbyRepository>(
            () => NearbyRepository(getIt()));
    getIt.registerLazySingleton<BaseSettingRepository>(() => SettingRepository(getIt()));

    ///

    getIt.registerLazySingleton<LoginWithEmailAndPasswordUseCase>(
            () => LoginWithEmailAndPasswordUseCase(getIt()));
    getIt.registerLazySingleton<RegisterUseCase>(
            () => RegisterUseCase(getIt()));
    getIt.registerLazySingleton<GenderMaleOrFemaleUseCase>(
            () => GenderMaleOrFemaleUseCase(getIt()));
    getIt.registerLazySingleton<VerifyCodeUseCAse>(
            () => VerifyCodeUseCAse(getIt()));
    getIt.registerLazySingleton<ForgetPasswordOrRecentCodeUseCase>(
            () => ForgetPasswordOrRecentCodeUseCase(getIt()));
     getIt.registerLazySingleton<ResetPasswordUseCase>(
                () => ResetPasswordUseCase(getIt()));

    getIt.registerLazySingleton<CategoriesUseCase>(
            () => CategoriesUseCase(getIt()));
    getIt.registerLazySingleton<PopularProviderUseCase>(
            () => PopularProviderUseCase(getIt()));
    getIt.registerLazySingleton<ProviderDetailsUseCase>(
            () => ProviderDetailsUseCase(getIt()));
    getIt.registerLazySingleton<AddReviewsForProviderUseCase>(
            () => AddReviewsForProviderUseCase(getIt()));
    getIt.registerLazySingleton<ProvidersUseCase>(
            () => ProvidersUseCase(getIt()));
    getIt.registerLazySingleton<SubCategoriesUseCase>(
            () => SubCategoriesUseCase(getIt()));
    getIt.registerLazySingleton<ProviderTimesUseCase>(
            () => ProviderTimesUseCase(getIt()));
    getIt.registerLazySingleton<SearchUseCase>(
            () => SearchUseCase(getIt()));
    getIt.registerLazySingleton<AddAppointmentUseCase>(
            () => AddAppointmentUseCase(getIt()));
    getIt.registerLazySingleton<LastAppointmentUseCase>(
            () => LastAppointmentUseCase(getIt()));


    getIt.registerLazySingleton<GetAllScheduleUseCase>(
            () => GetAllScheduleUseCase(getIt()));
    getIt.registerLazySingleton<GetScheduleDetailsByIdUseCase>(
            () => GetScheduleDetailsByIdUseCase(getIt()));
    getIt.registerLazySingleton<CancelScheduleUseCase>(
            () => CancelScheduleUseCase(getIt()));


    getIt.registerLazySingleton<SearchLocationUseCase>(
            () => SearchLocationUseCase(getIt()));

    /// settings
    ///UseCases
    getIt.registerLazySingleton<GetUserDtaUseCase>(() => GetUserDtaUseCase(getIt()));
    getIt.registerLazySingleton<UpdatePasswordUseCase>(() => UpdatePasswordUseCase(getIt()));
    getIt.registerLazySingleton<UpdateProfileUseCase>(() => UpdateProfileUseCase(getIt()));
    getIt.registerLazySingleton<SendFeedBackUseCase>(() => SendFeedBackUseCase(getIt()));
    getIt.registerLazySingleton<GetReviewDataUseCase>(() => GetReviewDataUseCase(getIt()));






    ///
    ///
    ///


    ///auth
    getIt.registerFactory<AuthenticationCubit>(
            () => AuthenticationCubit(getIt(),getIt(),getIt(),getIt(),getIt(),getIt()));




    ///core
    //

    getIt.registerLazySingleton<AppInterceptor>(() => AppInterceptor());
    getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(internetConnectionChecker:getIt()));
    getIt.registerLazySingleton(() => InternetConnectionChecker());




    ///shared

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerLazySingleton(() => sharedPreferences);


  }
}