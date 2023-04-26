import 'package:dartz/dartz.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/nearby/data/data_source/nearby_data_source.dart';
import 'package:wqty/nearby/data/models/search_Location_models/search_Location_response_model.dart';
import 'package:wqty/nearby/domain/repository/base_nearby_repository.dart';
import 'package:wqty/nearby/domain/use_cases/search_Location_use_case.dart';


class NearbyRepository extends BaseNearbyRepository {
  BaseNearbyDataSource baseNearbyDataSource;

  NearbyRepository(this.baseNearbyDataSource);

  @override
  Future<Either<ErrorResponseModel, SearchLocationResponseModel>> searchLocation(SearchLocationParameter searchLocationParameter) async{
    return await baseNearbyDataSource.searchLocation(searchLocationParameter);
  }

}
