import 'package:get_it/get_it.dart';
import 'package:wqty/authentication/data/data_source/authentication_data_source.dart';
import 'package:wqty/authentication/data/repository/authentication_repository.dart';
import 'package:wqty/authentication/domain/repository/base_authentication_repository.dart';
import 'package:wqty/authentication/domain/use_cases/Login_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/authentication/presentation/controller/authentication_cubit.dart';

final getIt = GetIt.instance;

class ServicesLocator {
  void init() {
    ///
    getIt.registerFactory<AuthenticationCubit>(
            () => AuthenticationCubit(getIt(),getIt(),getIt(),getIt(),getIt(),getIt()));


///
    getIt.registerLazySingleton<BaseAuthenticationDataSource>(
        () => AuthenticationDataSource());


///
    getIt.registerLazySingleton<BaseAuthenticationRepository>(
        () => AuthenticationRepository(getIt()));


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



  }
}