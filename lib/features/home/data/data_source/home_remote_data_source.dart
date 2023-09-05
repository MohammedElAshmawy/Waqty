import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/message_error.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/time_error.dart';
import 'package:wqty/core/errors_and_success_response/success/success_response.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/data/models/Last_appointment_model/Last_appointment_model.dart';
import 'package:wqty/features/home/data/models/appointment_models/appointment_request_model.dart';
import 'package:wqty/features/home/data/models/appointment_models/appointment_response_model.dart';
import 'package:wqty/features/home/data/models/categories_models/categories_response_model.dart';
import 'package:wqty/features/home/data/models/popular_provider_model/popular_request_model.dart';
import 'package:wqty/features/home/data/models/popular_provider_model/popular_response_model.dart';
import 'package:wqty/features/home/data/models/provider_times_model/provider_times_request_model.dart';
import 'package:wqty/features/home/data/models/provider_times_model/provider_times_response_model.dart';
import 'package:wqty/features/home/data/models/providers_details_models/provider_details_response_model.dart';
import 'package:wqty/features/home/data/models/providers_models/provider_response.dart';
import 'package:wqty/features/home/data/models/reviews_models/add_reviews_by_provider_model.dart';
import 'package:wqty/features/home/data/models/search_models/search_response_model.dart';
import 'package:wqty/features/home/data/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/features/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/popular_provider_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/search_use_case.dart';

abstract class BaseHomeRemoteDataSource {
  Future<CategoriesResponseModel> getCategories();

  Future<LastAppointmentModel> lastAppointment();

  Future<PopularResponseModel> getPopularProvider(
      PopularProviderParameter parameter);

  Future<SubCategoriesResponseModel> getSubCategories(IdParameter idParameter);

  Future<ProviderResponseModel> getProviders(IdParameter idParameter);

  Future<ProviderDetailsResponseModel> getProviderDetails(
      IdParameter idParameter);

  Future<Either<Failure, SuccessResponseModel>> addReviewForProvider(
      AddReviewParameter addReviewParameter);

  Future<Either<Failure, ProviderTimesResponseModel>> getProviderTimes(
      ProviderTimesParameter providerTimesParameter);

  Future<SearchResponseModel> searchNameOrCategory(
      SearchParameter searchParameter);

  Future<Either<Failure, AppointmentResponseModel>> addAppointment(
      AddAppointmentParameter addAppointmentParameter);
}

class HomeRemoteDataSource implements BaseHomeRemoteDataSource {
  ApiConsumer apiConsumer;

  HomeRemoteDataSource({required this.apiConsumer});

  @override
  Future<CategoriesResponseModel> getCategories() async {
    final response = await apiConsumer.get(EndPoints.homeCategoriesUrl, null);
    if (response.statusCode == 200) {
      return CategoriesResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<LastAppointmentModel> lastAppointment() async {
    final response = await apiConsumer.get(EndPoints.homeLastAppointmentUrl, {
      AppStrings.appAuthorization:
          "${AppStrings.appBearer} ${KApiConstant.userToken}",
    });
    if (response.statusCode == 200) {
      return LastAppointmentModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<PopularResponseModel> getPopularProvider(
      PopularProviderParameter parameter) async {
    final response = await apiConsumer.post(
        EndPoints.homePopularProviderUrl,
        PopularRequestModel(
          latitude: parameter.latitude,
          longitude: parameter.longitude,
        ).toJson(),
        null);

    if (response.statusCode == 200) {
      return PopularResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<SubCategoriesResponseModel> getSubCategories(
      IdParameter idParameter) async {
    final response = await apiConsumer.get(
        EndPoints.homeSubCategoriesUrl(idParameter.id), null);
    if (response.statusCode == 200) {
      return SubCategoriesResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<ProviderResponseModel> getProviders(IdParameter idParameter) async {
    final response =
        await apiConsumer.get(EndPoints.homeProvidersUrl(idParameter.id), null);
    if (response.statusCode == 200) {
      return ProviderResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<ProviderDetailsResponseModel> getProviderDetails(
      IdParameter idParameter) async {
    final response = await apiConsumer.get(
        EndPoints.homeProviderDetailsUrl(idParameter.id), null);
    if (response.statusCode == 200) {
      return ProviderDetailsResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, SuccessResponseModel>> addReviewForProvider(
      AddReviewParameter addReviewParameter) async {
    final response = await apiConsumer.post(
        EndPoints.homeAddReviewForProviderUrl,
        AddReviewRequestModel(
          providerId: addReviewParameter.providerId,
          rate: addReviewParameter.rate,
          review: addReviewParameter.review,
          recommended: addReviewParameter.recommended,
        ).toJson(),
        {
          AppStrings.appAuthorization:
              "${AppStrings.appBearer} ${KApiConstant.userToken}",
        });
    if (response.statusCode == 200) {
      return Right(SuccessResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, ProviderTimesResponseModel>> getProviderTimes(
      ProviderTimesParameter providerTimesParameter) async {
    final response = await apiConsumer.post(
        EndPoints.providerTimesUrl,
        ProviderTimesRequestModel(
          providerId: providerTimesParameter.providerId,
          date: providerTimesParameter.date,
        ).toJson(),
        {
          AppStrings.appAuthorization:
              "${AppStrings.appBearer} ${KApiConstant.userToken}",
        });

    if (response.statusCode == 200) {
      return Right(
          ProviderTimesResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<SearchResponseModel> searchNameOrCategory(
      SearchParameter searchParameter) async {
    final response = await apiConsumer.get(
      EndPoints.searchUrl(searchParameter.name),
      {
        AppStrings.appAuthorization:
            "${AppStrings.appBearer} ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return SearchResponseModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, AppointmentResponseModel>> addAppointment(
      AddAppointmentParameter addAppointmentParameter) async {
    final response = await apiConsumer.post(
        EndPoints.addAppointmentUrl,
        AppointmentRequestModel(
          typeOfRequest: addAppointmentParameter.typeOfRequest,
          name: addAppointmentParameter.name,
          countryCode: addAppointmentParameter.countryCode,
          phone: addAppointmentParameter.phone,
          gender: addAppointmentParameter.gender,
          age: addAppointmentParameter.age,
          providerId: addAppointmentParameter.providerId,
          date: addAppointmentParameter.date,
          time: addAppointmentParameter.time,
          slotId: addAppointmentParameter.slotId,
          serviceIds: addAppointmentParameter.serviceIds,
        ).toJson(),
        {
          AppStrings.appAuthorization:
              "${AppStrings.appBearer} ${KApiConstant.userToken}",
        });

    if (response.statusCode == 200) {
      return Right(
          AppointmentResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(TimeError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

}
