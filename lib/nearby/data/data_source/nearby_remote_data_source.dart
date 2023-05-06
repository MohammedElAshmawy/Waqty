import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/errors/error_message_model.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/nearby/data/models/search_Location_models/search_Location_model.dart';
import 'package:wqty/nearby/domain/use_cases/search_Location_use_case.dart';

abstract class BaseNearbyDataSource {
  Future< SearchLocationModel> searchLocation(
      SearchLocationParameter searchLocationParameter);
}

class NearbyDataSource implements BaseNearbyDataSource {
  @override
  Future< SearchLocationModel> searchLocation(
      SearchLocationParameter searchLocationParameter) async {
    final url = KApiConstant.searchLocationUrl(searchLocationParameter.place);
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return SearchLocationModel.fromJson(json.decode(response.body));
    } else {
      throw ServerException(serverFailure:
      ServerFailure.fromJson(json.decode(response.body)));
    }
  }
}
