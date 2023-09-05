import 'package:wqty/features/home/data/models/search_models/search_data_model.dart';
import 'package:wqty/features/home/domain/entities/search/search_response.dart';

class SearchResponseModel extends SearchResponse {
  const SearchResponseModel({
    required super.status,
    required super.data,
  });

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) =>
      SearchResponseModel(
        status: json["status"],
        data: SearchDataModel.fromJson(json["data"]),
      );
}
