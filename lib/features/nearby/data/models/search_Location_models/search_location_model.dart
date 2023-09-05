import 'package:wqty/features/nearby/domain/entities/search_Location/search_location.dart';
import 'package:wqty/features/nearby/data/models/search_Location_models/providers_model.dart';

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
