import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';

import 'package:wqty/features/nearby/data/data_source/nearby_remote_data_source.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/search_location.dart';
import 'package:wqty/features/nearby/domain/repository/base_nearby_repository.dart';
import 'package:wqty/features/nearby/domain/use_cases/search_Location_use_case.dart';

class NearbyRepository extends BaseNearbyRepository {
  final BaseNearbyDataSource baseNearbyDataSource;

  NearbyRepository(this.baseNearbyDataSource);

  @override
  Future<Either<Failure, SearchLocation>> searchLocation(
      SearchLocationParameter searchLocationParameter) async {
    try {
      return right(
          await baseNearbyDataSource.searchLocation(searchLocationParameter));
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
