import 'package:wqty/features/home/data/models/provider_model.dart';
import 'package:wqty/features/home/domain/entities/popular_provider/popular_response.dart';

class PopularResponseModel extends PopularResponse {
  const PopularResponseModel({
    required super.status,
    required super.data,
  });

  factory PopularResponseModel.fromJson(Map<String, dynamic> json) =>
      PopularResponseModel(
        status: json["status"],
        data: PopularDataModel.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": (data as PopularDataModel).toJson(),
      };
}

class PopularDataModel extends PopularData {
  const PopularDataModel({required super.categories});

  factory PopularDataModel.fromJson(Map<String, dynamic> json) =>
      PopularDataModel(
          categories: List<PopularCategoryModel>.from(json["categories"]
              .map((time) => PopularCategoryModel.fromJson(time))));

  Map<String, dynamic> toJson() => {
        "categories": List<dynamic>.from(
            categories.map((x) => (x as PopularCategoryModel).toJson())),
      };
}

class PopularCategoryModel extends PopularCategory {
  const PopularCategoryModel({
    required super.id,
    required super.title,
    required super.popular,
  });

  factory PopularCategoryModel.fromJson(Map<String, dynamic> json) =>
      PopularCategoryModel(
          id: json["id"],
          title: json["title"],
          popular: List<ProviderModel>.from(
              json["popular"].map((time) => ProviderModel.fromJson(time))));

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "popular": List<dynamic>.from(
            popular.map((x) => (x as ProviderModel).toJson())),
      };
}
