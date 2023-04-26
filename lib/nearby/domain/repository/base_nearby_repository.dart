
import 'package:dartz/dartz.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/nearby/domain/entities/search_Location/search_Location_response.dart';
import 'package:wqty/nearby/domain/use_cases/search_Location_use_case.dart';

abstract class BaseNearbyRepository{
  Future<Either<ErrorResponse,SearchLocationResponse>> searchLocation(SearchLocationParameter searchLocationParameter);

}