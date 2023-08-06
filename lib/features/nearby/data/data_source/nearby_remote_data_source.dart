import 'dart:convert';
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/nearby/data/models/search_Location_models/search_location_model.dart';
import 'package:wqty/features/nearby/domain/use_cases/search_Location_use_case.dart';

abstract class BaseNearbyDataSource {
  Future<SearchLocationModel> searchLocation(
      SearchLocationParameter searchLocationParameter);
}

class NearbyDataSource implements BaseNearbyDataSource {
  ApiConsumer apiConsumer;

  NearbyDataSource({required this.apiConsumer});

  @override
  Future<SearchLocationModel> searchLocation(
      SearchLocationParameter searchLocationParameter) async {
    final response = await apiConsumer.get(
      EndPoints.searchLocationUrl(searchLocationParameter.place),
      {
        AppStrings.appAuthorization:
            "${AppStrings.appBearer} ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return SearchLocationModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
}
