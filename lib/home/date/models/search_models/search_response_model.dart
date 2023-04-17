import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/domain/entities/search/search_response.dart';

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

class SearchDataModel extends SearchData {

  const SearchDataModel({
    required super.providersSearch,
    required super.categoriesSearch,
  });
  factory SearchDataModel.fromJson(Map<String, dynamic> json) =>
      SearchDataModel(
        providersSearch: List<SearchProviderModel>.from(json["provider"]
            .map((provider) => SearchProviderModel.fromJson(provider))),
        categoriesSearch: List<SearchCategoryModel>.from(json["category"]
            .map((category) => SearchCategoryModel.fromJson(category))),
      );

}

class SearchProviderModel extends SearchProvider {
  const SearchProviderModel({
    required super.id,
    required super.name,
    required super.photo,
    required super.subCategoryName,
    required super.createdAt,
    required super.clientTime,
    required super.padget,
    required super.rate,
  });
  ///
  factory SearchProviderModel.fromJson(Map<String, dynamic> json) =>
      SearchProviderModel(
        id: json["id"],
        name: json["name"],
        ///
        photo: json["name"],
        ///
        subCategoryName: json["name"],
        createdAt: json["created_at"],
        clientTime: json["client_time"],
        ///
        padget: json["client_time"],
        ///
        rate: json["client_time"],
      );

}

class SearchCategoryModel extends SearchCategory {

  const SearchCategoryModel({
    required super.id,
    required super.photo,
    required super.categoryName,
  });
  factory SearchCategoryModel.fromJson(Map<String, dynamic> json) =>
      SearchCategoryModel(
        id: json["id"],
        photo: KApiConstant.baseUrl+json["image"],
        categoryName: json["title"],
      );
}