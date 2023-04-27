import 'package:wqty/nearby/domain/entities/search_Location/search_Location.dart';
import 'package:wqty/nearby/data/models/search_Location_models/providers_model.dart';

class SearchLocationModel extends SearchLocation {
  const SearchLocationModel({
    required super.status,
    required super.data,
  });

  factory SearchLocationModel.fromJson(Map<String, dynamic> json) =>
      SearchLocationModel(
        status: json["status"],
        data: ProvidersModel.fromJson(json["data"]),
      );
}
