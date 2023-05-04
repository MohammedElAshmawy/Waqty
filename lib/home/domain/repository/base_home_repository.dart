
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/data/models/provider_times_model/provider_times_request_model.dart';
import 'package:wqty/home/domain/entities/Last_appointment/Last_appointment.dart';
import 'package:wqty/home/domain/entities/appointment/appointment_request.dart';
import 'package:wqty/home/domain/entities/categories/categories_response.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_request.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/domain/entities/providers/provider_response.dart';
import 'package:wqty/home/domain/entities/providers_details/provide_details_response.dart';
import 'package:wqty/home/domain/entities/reviews_by_provider/add_review_response_by_provider.dart';
import 'package:wqty/home/domain/entities/reviews_by_provider/add_reviews_by_provider.dart';
import 'package:wqty/home/domain/entities/reviews_by_provider/get_all_reviews_by_provider.dart';
import 'package:wqty/home/domain/entities/search/search_response.dart';
import 'package:wqty/home/domain/entities/sub_categories/sub_categories_response.dart';
import 'package:wqty/home/domain/entities/success_response/success_response.dart';
import 'package:wqty/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/home/domain/use_cases/search_use_case.dart';

abstract class BaseHomeRepository{
  Future<Either<ErrorResponse,CategoriesResponse>> getCategories();
  Future<Either<ErrorResponse,SubCategoriesResponse>> getSubCategories(IdParameter idParameter);
  Future<Either<ErrorResponse,ProviderResponse>> getProviders(IdParameter idParameter);
  Future<Either<ErrorResponse,ProviderDetailsResponse>> getProviderDetails(IdParameter idParameter);
  Future<Either<ErrorResponse,SuccessResponse>> addReviewForProvider(AddReviewParameter addReviewParameter);
  Future<Either<ErrorResponse,ProviderTimesResponse>> getProviderTimes(ProviderTimesParameter providerTimesParameter);
  Future<Either<ErrorResponse,SearchResponse>> searchNameOrCategory(SearchParameter searchParameter);
  Future<Either<ErrorResponse,SuccessResponse>> addAppointment(AddAppointmentParameter addAppointmentParameter);
  Future<Either<Failure,LastAppointment>> lastAppointment();

}