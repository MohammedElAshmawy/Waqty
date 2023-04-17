
import 'package:dartz/dartz.dart';
import 'package:wqty/home/date/models/provider_times_model/provider_times_request_model.dart';
import 'package:wqty/home/domain/entities/appointment/appointment_request.dart';
import 'package:wqty/home/domain/entities/appointment/appointment_response.dart';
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

abstract class BaseHomeRepository{
  Future<Either<ErrorResponse,CategoriesResponse>> getCategories();
  Future<Either<ErrorResponse,SubCategoriesResponse>> getSubCategories(int id);
  Future<Either<ErrorResponse,ProviderResponse>> getProviders(int id);
  Future<Either<ErrorResponse,ProviderDetailsResponse>> getProviderDetails(int id);
  Future<Either<ErrorResponse,SuccessResponse>> addReviewForProvider(AddReviewRequest addReviewRequest);
  Future<Either<ErrorResponse,ProviderTimesResponse>> getProviderTimes(ProviderTimesRequest providerTimesRequest);
  Future<Either<ErrorResponse,SearchResponse>> searchNameOrCategory(String name);
  Future<Either<ErrorResponse,SuccessResponse>> addAppointment(AppointmentRequest appointmentRequest);

}