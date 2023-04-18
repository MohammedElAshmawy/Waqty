import 'package:dartz/dartz.dart';
import 'package:wqty/home/date/data_source/home_data_source.dart';
import 'package:wqty/home/date/models/categories_models/categories_response_model.dart';
import 'package:wqty/home/date/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/home/date/models/provider_times_model/provider_times_request_model.dart';
import 'package:wqty/home/date/models/provider_times_model/provider_times_response_model.dart';
import 'package:wqty/home/date/models/providers_details_models/provide_response.dart';
import 'package:wqty/home/date/models/providers_models/provider_response.dart';
import 'package:wqty/home/date/models/reviews_models/get_all_reviews_by_provider_model.dart';
import 'package:wqty/home/date/models/search_models/search_response_model.dart';
import 'package:wqty/home/date/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/home/date/models/success_response_models/success_response_model.dart';
import 'package:wqty/home/domain/entities/appointment/appointment_request.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_request.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/domain/entities/reviews_by_provider/add_reviews_by_provider.dart';
import 'package:wqty/home/domain/entities/search/search_response.dart';
import 'package:wqty/home/domain/entities/success_response/success_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class HomeRepository extends BaseHomeRepository {
  BaseHomeDataSource baseHomeDataSource;

  HomeRepository(this.baseHomeDataSource);

  @override
  Future<Either<ErrorResponseModel, CategoriesResponseModel>>
      getCategories() async {
    return await baseHomeDataSource.getCategories();
  }
  @override
  Future<Either<ErrorResponseModel, SubCategoriesResponseModel>> getSubCategories(int id)async {
    return await baseHomeDataSource.getSubCategories(id);
  }

  @override
  Future<Either<ErrorResponseModel, ProviderResponseModel>> getProviders(int id)async {
    return await baseHomeDataSource.getProviders(id);
  }



  @override
  Future<Either<ErrorResponseModel, ProviderDetailsResponseModel>>
      getProviderDetails(int id) async {
    return await baseHomeDataSource.getProviderDetails(id);
  }

  // @override
  // Future<Either<ErrorResponseModel, AllReviewsResponseModel>>
  //     getAllReviewsForProvider() async {
  //   return await baseHomeDataSource.getAllReviewsForProvider();
  // }

  @override
  Future<Either<ErrorResponseModel, SuccessResponseModel>>
      addReviewForProvider(AddReviewRequest addReviewRequest) async {
    return await baseHomeDataSource.addReviewForProvider(
      addReviewRequest.providerId,
      addReviewRequest.rate,
      addReviewRequest.review,
      addReviewRequest.recommended,
    );
  }

  @override
  Future<Either<ErrorResponseModel, ProviderTimesResponseModel>> getProviderTimes(ProviderTimesRequest providerTimesRequest) async {
    return await baseHomeDataSource.getProviderTimes(providerTimesRequest);
  }

  @override
  Future<Either<ErrorResponseModel, SearchResponseModel>> searchNameOrCategory(String name) async{
    return await baseHomeDataSource.searchNameOrCategory(name);
  }

  @override
  Future<Either<ErrorResponse, SuccessResponse>> addAppointment(
      AppointmentRequest appointmentRequest) async {
    return await baseHomeDataSource.addAppointment(
        typeOfRequest: appointmentRequest.typeOfRequest,
        name: appointmentRequest.name,
        countryCode: appointmentRequest.countryCode,
        phone: appointmentRequest.phone,
        providerId: appointmentRequest.providerId,
        date: appointmentRequest.date,
        time: appointmentRequest.time,
        slotId: appointmentRequest.slotId,
        examinationType: appointmentRequest.examinationType);
  }
}
