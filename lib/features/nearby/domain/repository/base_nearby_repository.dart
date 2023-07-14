
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/search_location.dart';
import 'package:wqty/features/nearby/domain/use_cases/search_Location_use_case.dart';

abstract class BaseNearbyRepository{
  Future<Either<Failure,SearchLocation>> searchLocation(SearchLocationParameter searchLocationParameter);

}