import 'package:dartz/dartz.dart';
import 'package:wqty/core/errors_and_success_response/success/success_response.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/data/data_source/home_local_data_source.dart';
import 'package:wqty/features/home/data/data_source/home_remote_data_source.dart';
import 'package:wqty/features/home/data/models/appointment_models/appointment_response_model.dart';
import 'package:wqty/features/home/data/models/categories_models/categories_response_model.dart';
import 'package:wqty/features/home/data/models/popular_provider_model/popular_response_model.dart';
import 'package:wqty/features/home/data/models/provider_times_model/provider_times_response_model.dart';
import 'package:wqty/features/home/data/models/providers_details_models/provider_details_response_model.dart';
import 'package:wqty/features/home/data/models/providers_models/provider_response.dart';
import 'package:wqty/features/home/data/models/search_models/search_response_model.dart';
import 'package:wqty/features/home/data/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/features/home/domain/entities/Last_appointment/Last_appointment.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';
import 'package:wqty/features/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/popular_provider_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/search_use_case.dart';

class HomeRepository extends BaseHomeRepository {
  final NetworkInfo networkInfo;
  final BaseHomeRemoteDataSource baseHomeRemoteDataSource;
  final BaseHomeLocalDataSource baseHomeLocalDataSource;

  HomeRepository({
    required this.networkInfo,
    required this.baseHomeRemoteDataSource,
    required this.baseHomeLocalDataSource,
  });

  @override
  Future<Either<Failure, CategoriesResponseModel>> getCategories() async {
    if(await networkInfo.isOnline){
      try {
        final remoteCategories =await baseHomeRemoteDataSource.getCategories();
        await baseHomeLocalDataSource.cashData(remoteCategories,AppStrings.saveGetCategoriesToShared);
        return right(remoteCategories);
      } on ServerException catch (failure) {
        return left(ServerFailure(message: failure.serverFailure.message));
      }
    }else{
      try {
        return right(await baseHomeLocalDataSource.getCategories());
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }

  }

  @override
  Future<Either<Failure, LastAppointment>> lastAppointment() async {
    if(await networkInfo.isOnline){
      try {
        final remoteLastAppointment =await baseHomeRemoteDataSource.lastAppointment();
        await baseHomeLocalDataSource.cashData(remoteLastAppointment,AppStrings.saveLastAppointmentToShared);
        return right(remoteLastAppointment);
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    }else{
      try {
        return right(await baseHomeLocalDataSource.lastAppointment());
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, PopularResponseModel>> getPopularProviders(
      PopularProviderParameter parameter) async {
    if (await networkInfo.isOnline) {
      try {
        final remotePopularProviders =
            await baseHomeRemoteDataSource.getPopularProvider(parameter);
        await baseHomeLocalDataSource.cashData(
            remotePopularProviders, AppStrings.savePopularProviderToShared);
        return right(remotePopularProviders);
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    } else {
      try {
        return right(await baseHomeLocalDataSource.getPopularProvider());
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, SubCategoriesResponseModel>> getSubCategories(
      IdParameter idParameter) async {
    if (await networkInfo.isOnline) {
      try {
        final remoteSubCategories =
            await baseHomeRemoteDataSource.getSubCategories(idParameter);
        await baseHomeLocalDataSource.cashData(
            remoteSubCategories, AppStrings.saveSubCategoriesToShared(idParameter.id));
        return right(remoteSubCategories);
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    } else {
      try {
        return right(await baseHomeLocalDataSource.getSubCategories(idParameter));
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, ProviderResponseModel>> getProviders(
      IdParameter idParameter) async {
    if (await networkInfo.isOnline) {
      try {
        final remoteProviders =
        await baseHomeRemoteDataSource.getProviders(idParameter);
        await baseHomeLocalDataSource.cashData(
            remoteProviders, AppStrings.saveGetProvidersToShared(idParameter.id));
        return right(remoteProviders);
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    } else {
      try {
        return right(await baseHomeLocalDataSource.getProviders(idParameter));
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, ProviderDetailsResponseModel>> getProviderDetails(
      IdParameter idParameter) async {
    if (await networkInfo.isOnline) {
      try {
        final remoteProviderDetails =
        await baseHomeRemoteDataSource.getProviderDetails(idParameter);
        await baseHomeLocalDataSource.cashData(
            remoteProviderDetails, AppStrings.saveGetProviderDetailsToShared(idParameter.id));
        return right(remoteProviderDetails);
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    } else {
      try {
        return right(await baseHomeLocalDataSource.getProviderDetails(idParameter));
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> addReviewForProvider(
      AddReviewParameter addReviewParameter) async {
    try {
      return await baseHomeRemoteDataSource.addReviewForProvider(addReviewParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ProviderTimesResponseModel>> getProviderTimes(
      ProviderTimesParameter providerTimesParameter) async {
    try {
      return await baseHomeRemoteDataSource.getProviderTimes(providerTimesParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, SearchResponseModel>> searchNameOrCategory(
      SearchParameter searchParameter) async {
    try {
      return right(
          await baseHomeRemoteDataSource.searchNameOrCategory(searchParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, AppointmentResponseModel>> addAppointment(
      AddAppointmentParameter addAppointmentParameter) async {
    try {
      return await baseHomeRemoteDataSource.addAppointment(addAppointmentParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }


}
