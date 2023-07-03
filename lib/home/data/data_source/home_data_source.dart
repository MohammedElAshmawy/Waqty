import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/errors/message_error.dart';
import 'package:wqty/core/network/errors/time_error.dart';
import 'package:wqty/core/network/success/success_response.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/data/models/Last_appointment_model/Last_appointment_model.dart';
import 'package:wqty/home/data/models/appointment_models/appointment_request_model.dart';
import 'package:wqty/home/data/models/appointment_models/appointment_response_model.dart';
import 'package:wqty/home/data/models/categories_models/categories_response_model.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/home/data/models/popular_provider_model/popular_request_model.dart';
import 'package:wqty/home/data/models/popular_provider_model/popular_response_model.dart';
import 'package:wqty/home/data/models/provider_times_model/provider_times_request_model.dart';
import 'package:wqty/home/data/models/provider_times_model/provider_times_response_model.dart';
import 'package:wqty/home/data/models/providers_details_models/provider_details_response_model.dart';
import 'package:wqty/home/data/models/providers_models/provider_response.dart';
import 'package:wqty/home/data/models/reviews_models/add_reviews_by_provider_model.dart';
import 'package:wqty/home/data/models/search_models/search_response_model.dart';
import 'package:wqty/home/data/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/home/domain/use_cases/popular_provider_use_case.dart';
import 'package:wqty/home/domain/use_cases/search_use_case.dart';

abstract class BaseHomeDataSource {
  Future<Either<Failure, CategoriesResponseModel>> getCategories();
  Future<Either<Failure, PopularResponseModel>> getPopularProvider(PopularProviderParameter parameter);
  Future<Either<Failure, SubCategoriesResponseModel>> getSubCategories(IdParameter idParameter);
  Future<Either<Failure, ProviderResponseModel>> getProviders(IdParameter idParameter);
  Future<Either<Failure, ProviderDetailsResponseModel>>
      getProviderDetails(IdParameter idParameter);

  Future<Either<Failure, SuccessResponseModel>>
      addReviewForProvider(AddReviewParameter addReviewParameter);
  ///
  Future<Either<ErrorResponseModel, ProviderTimesResponseModel>> getProviderTimes(ProviderTimesParameter providerTimesParameter);
  Future<Either<Failure, SearchResponseModel>> searchNameOrCategory(SearchParameter searchParameter);
  Future<Either<Failure, AppointmentResponseModel>> addAppointment(AddAppointmentParameter addAppointmentParameter);
  Future<Either<Failure,LastAppointmentModel>> lastAppointment();

}

class HomeDataSource implements BaseHomeDataSource {

  @override
  Future<Either<Failure, CategoriesResponseModel>> getCategories() async {
    final url = KApiConstant.homeCategoriesUrl();
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          CategoriesResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
  @override
  Future<Either<Failure, PopularResponseModel>> getPopularProvider(PopularProviderParameter parameter) async {
    final url = KApiConstant.homePopularProviderUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        PopularRequestModel(
          latitude: parameter.latitude,
          longitude: parameter.longitude,
        ).toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return Right(
          PopularResponseModel.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, SubCategoriesResponseModel>> getSubCategories(
      IdParameter idParameter) async {
    final url = KApiConstant.homeSubCategoriesUrl(idParameter.id);
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          SubCategoriesResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, ProviderResponseModel>> getProviders(
      IdParameter idParameter) async {
    final url = KApiConstant.homeProvidersUrl(idParameter.id);
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {

      return Right(ProviderResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, ProviderDetailsResponseModel>> getProviderDetails(
      IdParameter idParameter) async {
    final url = KApiConstant.homeProviderDetailsUrl(idParameter.id);
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          ProviderDetailsResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
///
  @override
  Future<Either<Failure, SuccessResponseModel>> addReviewForProvider(
      AddReviewParameter addReviewParameter) async {
    final url = KApiConstant.homeAddReviewForProviderUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        AddReviewRequestModel(
          providerId: addReviewParameter.providerId,
          rate: addReviewParameter.rate,
          review: addReviewParameter.review,
          recommended: addReviewParameter.recommended,
        ).toJson(),
      ),
    );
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
  Future<Either<ErrorResponseModel, ProviderTimesResponseModel>>
  getProviderTimes(ProviderTimesParameter providerTimesParameter) async {
    final url = KApiConstant.baseUrl + KApiConstant.providerTimesUrl;
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      ///
      body: json.encode(
        ProviderTimesRequestModel(
         providerId: providerTimesParameter.providerId,
         date: providerTimesParameter.date,
        ).toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return Right(ProviderTimesResponseModel.fromJson(json.decode(response.body)));
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, SearchResponseModel>> searchNameOrCategory(
      SearchParameter searchParameter) async {
    final url = KApiConstant.searchUrl(searchParameter.name);
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(SearchResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, AppointmentResponseModel>> addAppointment(
      AddAppointmentParameter addAppointmentParameter) async {
    final url = KApiConstant.addAppointmentUrl();
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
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
      ),
    );
    if (response.statusCode == 200) {
      return Right(
          AppointmentResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 400) {
      return Left(TimeError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, LastAppointmentModel>> lastAppointment() async {
    final url = KApiConstant.homeLastAppointmentUrl();
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(LastAppointmentModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
}
