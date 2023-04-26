
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/nearby/domain/entities/search_Location/search_Location_response.dart';



class SearchLocationResponseModel extends SearchLocationResponse {

  const SearchLocationResponseModel({
    required super.status,
    required super.data,
  });

  factory SearchLocationResponseModel.fromJson(Map<String, dynamic> json) =>
      SearchLocationResponseModel(
        status: json["status"],
        data: SearchLocationDataModel.fromJson(json["data"]),
      );
}

class SearchLocationDataModel extends SearchLocationData {

  const SearchLocationDataModel({
    required super.providersSearch,
  });
  factory SearchLocationDataModel.fromJson(Map<String, dynamic> json) =>
      SearchLocationDataModel(
        providersSearch: List<SearchLocationProviderModel>.from(json["providers"]
            .map((provider) => SearchLocationProviderModel.fromJson(provider))),
      );

}

class SearchLocationProviderModel extends SearchLocationProvider {
  const SearchLocationProviderModel({
    required super.id,
    required super.name,
    required super.photo,
    required super.description,
    required super.specialist,
    required super.rate,
  });

  factory SearchLocationProviderModel.fromJson(Map<String, dynamic> json) =>
      SearchLocationProviderModel(
        id: json["id"],
        name: json["name"],
        photo: KApiConstant.baseUrl+json["avtar"],
        description: json["description"],
        specialist: json["specialist"],
        rate: json["avg_rating"]??0,
      );

}

