import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/data/data_source/home_data_source.dart';
import 'package:wqty/home/data/models/categories_models/categories_response_model.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/home/data/models/provider_times_model/provider_times_response_model.dart';
import 'package:wqty/home/data/models/providers_details_models/provider_details_response_model.dart';
import 'package:wqty/home/data/models/providers_models/provider_response.dart';
import 'package:wqty/home/data/models/search_models/search_response_model.dart';
import 'package:wqty/home/data/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/home/data/models/success_response_models/success_response_model.dart';
import 'package:wqty/home/domain/entities/Last_appointment/Last_appointment.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/success_response/success_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';
import 'package:wqty/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/home/domain/use_cases/search_use_case.dart';

class HomeRepository extends BaseHomeRepository {
  BaseHomeDataSource baseHomeDataSource;

  HomeRepository(this.baseHomeDataSource);

  @override
  Future<Either<Failure, CategoriesResponseModel>> getCategories() async {
    try {
      return await baseHomeDataSource.getCategories();
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, SubCategoriesResponseModel>> getSubCategories(
      IdParameter idParameter) async {
    try {
      return await baseHomeDataSource.getSubCategories(idParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ProviderResponseModel>> getProviders(
      IdParameter idParameter) async {
    try {
      return await baseHomeDataSource.getProviders(idParameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<ErrorResponseModel, ProviderDetailsResponseModel>>
      getProviderDetails(IdParameter idParameter) async {
    return await baseHomeDataSource.getProviderDetails(idParameter);
  }

  // @override
  // Future<Either<ErrorResponseModel, AllReviewsResponseModel>>
  //     getAllReviewsForProvider() async {
  //   return await baseHomeDataSource.getAllReviewsForProvider();
  // }

  @override
  Future<Either<ErrorResponseModel, SuccessResponseModel>>
      addReviewForProvider(AddReviewParameter addReviewParameter) async {
    return await baseHomeDataSource.addReviewForProvider(addReviewParameter);
  }

  @override
  Future<Either<ErrorResponseModel, ProviderTimesResponseModel>> getProviderTimes(ProviderTimesParameter providerTimesParameter) async {
    return await baseHomeDataSource.getProviderTimes(providerTimesParameter);
  }

  @override
  Future<Either<ErrorResponseModel, SearchResponseModel>> searchNameOrCategory(SearchParameter searchParameter) async{
    return await baseHomeDataSource.searchNameOrCategory(searchParameter);
  }

  @override
  Future<Either<ErrorResponse, SuccessResponse>> addAppointment(
      AddAppointmentParameter addAppointmentParameter) async {
    return await baseHomeDataSource.addAppointment(addAppointmentParameter);
  }

  @override
  Future<Either<Failure, LastAppointment>> lastAppointment() async {
    try {
      return Right(await baseHomeDataSource.lastAppointment());
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

}
