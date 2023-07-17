import 'package:dartz/dartz.dart';
import 'package:wqty/core/errors_and_success_response/success/success_response.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/Last_appointment/Last_appointment.dart';
import 'package:wqty/features/home/domain/entities/appointment/appointment_response.dart';
import 'package:wqty/features/home/domain/entities/categories/categories_response.dart';
import 'package:wqty/features/home/domain/entities/popular_provider/popular_response.dart';
import 'package:wqty/features/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/features/home/domain/entities/providers/provider_response.dart';
import 'package:wqty/features/home/domain/entities/providers_details/provide_details_response.dart';
import 'package:wqty/features/home/domain/entities/search/search_response.dart';
import 'package:wqty/features/home/domain/entities/sub_categories/sub_categories_response.dart';
import 'package:wqty/features/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/add_review_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/popular_provider_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/search_use_case.dart';

abstract class BaseHomeRepository{

  Future<Either<Failure,CategoriesResponse>> getCategories();
  Future<Either<Failure,LastAppointment>> lastAppointment();
  Future<Either<Failure,PopularResponse>> getPopularProviders(PopularProviderParameter parameter);
  Future<Either<Failure,SubCategoriesResponse>> getSubCategories(IdParameter idParameter);
  Future<Either<Failure,ProviderResponse>> getProviders(IdParameter idParameter);
  Future<Either<Failure,ProviderDetailsResponse>> getProviderDetails(IdParameter idParameter);
  Future<Either<Failure,SuccessResponseModel>> addReviewForProvider(AddReviewParameter addReviewParameter);

  Future<Either<Failure,ProviderTimesResponse>> getProviderTimes(ProviderTimesParameter providerTimesParameter);
  Future<Either<Failure,SearchResponse>> searchNameOrCategory(SearchParameter searchParameter);
  Future<Either<Failure,AppointmentResponse>> addAppointment(AddAppointmentParameter addAppointmentParameter);


}