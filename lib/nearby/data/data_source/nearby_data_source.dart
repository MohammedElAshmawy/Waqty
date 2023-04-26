import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';
import 'package:wqty/nearby/data/models/search_Location_models/search_Location_response_model.dart';
import 'package:wqty/nearby/domain/use_cases/search_Location_use_case.dart';


abstract class BaseNearbyDataSource {
  Future<Either<ErrorResponseModel, SearchLocationResponseModel>> searchLocation(SearchLocationParameter searchLocationParameter);

}

class NearbyDataSource implements BaseNearbyDataSource {
  @override
  Future<Either<ErrorResponseModel, SearchLocationResponseModel>> searchLocation(SearchLocationParameter searchLocationParameter) async{

    final url = KApiConstant.baseUrl + KApiConstant.searchLocationUrl+"${searchLocationParameter.place}";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          SearchLocationResponseModel.fromJson(json.decode(response.body)));
    } else {
      return Left(ErrorResponseModel.fromJson(json.decode(response.body)));
    }
  }
}
