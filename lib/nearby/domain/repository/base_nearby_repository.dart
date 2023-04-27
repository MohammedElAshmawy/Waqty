
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/nearby/domain/entities/search_Location/search_Location.dart';
import 'package:wqty/nearby/domain/use_cases/search_Location_use_case.dart';

abstract class BaseNearbyRepository{
  Future<Either<Failure,SearchLocation>> searchLocation(SearchLocationParameter searchLocationParameter);

}