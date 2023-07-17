import 'package:dartz/dartz.dart';
import 'package:wqty/core/errors_and_success_response/success/success_response.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/data/data_source/home_data_source.dart';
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
  BaseHomeDataSource baseHomeDataSource;

  HomeRepository(this.baseHomeDataSource);

  @override
  Future<Either<Failure, CategoriesResponseModel>> getCategories() async {
    try {
      return right(await baseHomeDataSource.getCategories());
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, PopularResponseModel>> getPopularProviders(PopularProviderParameter parameter)async {
    try {
      return right(await baseHomeDataSource.getPopularProvider(parameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, SubCategoriesResponseModel>> getSubCategories(
      IdParameter idParameter) async {
    try {
      return right(await baseHomeDataSource.getSubCategories(idParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ProviderResponseModel>> getProviders(
      IdParameter idParameter) async {
    try {
      return right(await baseHomeDataSource.getProviders(idParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ProviderDetailsResponseModel>> getProviderDetails(
      IdParameter idParameter) async {
    try {
      return right(await baseHomeDataSource.getProviderDetails(idParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> addReviewForProvider(
      AddReviewParameter addReviewParameter) async {
    try {
      return await baseHomeDataSource.addReviewForProvider(addReviewParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ProviderTimesResponseModel>>
      getProviderTimes(ProviderTimesParameter providerTimesParameter) async {
    try {
      return await baseHomeDataSource.getProviderTimes(providerTimesParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, SearchResponseModel>> searchNameOrCategory(
      SearchParameter searchParameter) async {
    try {
      return right(await baseHomeDataSource.searchNameOrCategory(searchParameter));
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, AppointmentResponseModel>> addAppointment(
      AddAppointmentParameter addAppointmentParameter) async {
    try {
      print(123123);
      print(baseHomeDataSource.addAppointment(addAppointmentParameter));
      return await baseHomeDataSource.addAppointment(addAppointmentParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, LastAppointment>> lastAppointment() async {
    try {
      return right(await baseHomeDataSource.lastAppointment());
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }


}
