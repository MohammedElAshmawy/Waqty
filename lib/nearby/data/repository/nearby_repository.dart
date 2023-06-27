import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';

import 'package:wqty/nearby/data/data_source/nearby_remote_data_source.dart';
import 'package:wqty/nearby/domain/entities/search_Location/search_Location.dart';
import 'package:wqty/nearby/domain/repository/base_nearby_repository.dart';
import 'package:wqty/nearby/domain/use_cases/search_Location_use_case.dart';

class NearbyRepository extends BaseNearbyRepository {
  BaseNearbyDataSource baseNearbyDataSource;

  NearbyRepository(this.baseNearbyDataSource);

  @override
  Future<Either<Failure, SearchLocation>> searchLocation(
      SearchLocationParameter searchLocationParameter) async {
    try {
      print(baseNearbyDataSource.searchLocation(searchLocationParameter));
      return right(
          await baseNearbyDataSource.searchLocation(searchLocationParameter));
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
