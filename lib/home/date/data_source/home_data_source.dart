import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dartz/dartz.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/date/models/appointment_models/appointment_request_model.dart';
import 'package:wqty/home/date/models/categories_models/categories_response_model.dart';
import 'package:wqty/home/date/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/home/date/models/provider_times_model/provider_times_request_model.dart';
import 'package:wqty/home/date/models/provider_times_model/provider_times_response_model.dart';
import 'package:wqty/home/date/models/providers_details_models/provide_response.dart';
import 'package:wqty/home/date/models/providers_models/provider_response.dart';
import 'package:wqty/home/date/models/reviews_models/add_reviews_by_provider_model.dart';
import 'package:wqty/home/date/models/search_models/search_response_model.dart';
import 'package:wqty/home/date/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/home/date/models/success_response_models/success_response_model.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_request.dart';

abstract class BaseHomeDataSource {
  Future<Either<ErrorResponseModel, CategoriesResponseModel>> getCategories();
  Future<Either<ErrorResponseModel, SubCategoriesResponseModel>> getSubCategories(int id);
  Future<Either<ErrorResponseModel, ProviderResponseModel>>
  getProviders(int id);
  Future<Either<ErrorResponseModel, ProviderDetailsResponseModel>>
      getProviderDetails(int id);
///
  Future<Either<ErrorResponseModel, SuccessResponseModel>>
      addReviewForProvider(
          int providerId, int rate, String review, int recommended);
  Future<Either<ErrorResponseModel, ProviderTimesResponseModel>> getProviderTimes(ProviderTimesRequest providerTimesRequest);
  Future<Either<ErrorResponseModel, SearchResponseModel>> searchNameOrCategory(String name);
  Future<Either<ErrorResponseModel, SuccessResponseModel>>
  addAppointment({
     required int typeOfRequest,
     String? name,
     String? countryCode,
     String? phone,
     required int providerId,
     required String date,
     required String time,
     required String slotId,
     required int examinationType,
  });

}

class HomeDataSource implements BaseHomeDataSource {

  @override
  Future<Either<ErrorResponseModel, CategoriesResponseModel>> getCategories() async {
    final url = KApiConstant.baseUrl + KApiConstant.homeCategoriesUrl;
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
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorResponseModel, ProviderResponseModel>> getProviders(int id)async {
    final url = KApiConstant.baseUrl + KApiConstant.providersUrl+"${id}";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          ProviderResponseModel.fromJson(json.decode(response.body)));
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorResponseModel, SubCategoriesResponseModel>> getSubCategories(int id)async {
    final url = KApiConstant.baseUrl + KApiConstant.subCategoriesUrl+"${id}";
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
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorResponseModel, ProviderDetailsResponseModel>>
      getProviderDetails(int id) async {
    final url = KApiConstant.baseUrl + KApiConstant.providersDetailsUrl+"${id}";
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
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }

  // @override
  // Future<Either<ErrorResponseModel, AllReviewsResponseModel>>
  //     getAllReviewsForProvider() async {
  //   final url = KApiConstant.baseUrl + KApiConstant.allReviewsUrl;
  //   final Response = await http.get(
  //     Uri.parse(url),
  //     headers: {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer ${KApiConstant.userToken}",
  //     },
  //   );
  //   if (Response.statusCode == 200) {
  //     return Right(
  //         AllReviewsResponseModel.fromJson(json.decode(Response.body)));
  //   } else {
  //     return Left(ErrorResponseModel.fromJson(json.decode(Response.body)));
  //   }
  // }

  @override
  Future<Either<ErrorResponseModel, SuccessResponseModel>>
      addReviewForProvider(
          int providerId, int rate, String review, int recommended) async {
    final url = KApiConstant.baseUrl + KApiConstant.addReviewUrl;
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        AddReviewRequestModel(
                providerId: providerId,
                rate: rate,
                review: review,
                recommended: recommended)
            .toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return Right(SuccessResponseModel.fromJson(json.decode(response.body)));
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }
  @override
  Future<Either<ErrorResponseModel, ProviderTimesResponseModel>>
  getProviderTimes(ProviderTimesRequest providerTimesRequest) async {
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
         providerId: providerTimesRequest.providerId,
         date: providerTimesRequest.date,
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
  Future<Either<ErrorResponseModel, SearchResponseModel>> searchNameOrCategory(String name) async{

    final url = KApiConstant.baseUrl + KApiConstant.searchUrl+"${name}";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          SearchResponseModel.fromJson(json.decode(response.body)));
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<ErrorResponseModel, SuccessResponseModel>> addAppointment(
      {required int typeOfRequest,
      String? name,
      String? countryCode,
      String? phone,
      required int providerId,
      required String date,
      required String time,
      required String slotId,
      required int examinationType}) async{

    final url = KApiConstant.baseUrl + KApiConstant.addAppointmentUrl;
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
      body: json.encode(
        AppointmentRequestModel(
          typeOfRequest: typeOfRequest,
          name: name,
          countryCode: countryCode,
          phone: phone,
          providerId: providerId,
          date: date,
          time: time,
          slotId: slotId,
          examinationType: examinationType,
        ).toJson(),
      ),
    );
    if (response.statusCode == 200) {
      return Right(SuccessResponseModel.fromJson(json.decode(response.body)));
    } else {
      print(response.body);
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }
}
