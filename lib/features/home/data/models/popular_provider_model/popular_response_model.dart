import 'package:wqty/features/home/data/models/provider_model.dart';
import 'package:wqty/features/home/domain/entities/popular_provider/popular_response.dart';

class PopularResponseModel extends PopularResponse{

  const PopularResponseModel({
    required super.status,

    required super.data,
  });
  factory PopularResponseModel.fromJson(Map<String, dynamic> json) =>
      PopularResponseModel(
        status: json["status"],
        data: PopularDataModel.fromJson(json["data"]),
      );


}

class PopularDataModel extends PopularData {
  const PopularDataModel({required super.categories});
  factory PopularDataModel.fromJson(Map<String, dynamic> json) =>
      PopularDataModel(
          categories:List<PopularCategoryModel>.from(json["categories"].map((time) => PopularCategoryModel.fromJson(time)))
      );

}

class PopularCategoryModel extends PopularCategory{
  const PopularCategoryModel({
    required super.id,
    required super.title,
    required super.popular,
  });

  factory PopularCategoryModel.fromJson(Map<String, dynamic> json) =>
      PopularCategoryModel(
        id: json["id"],
        title: json["title"],
        popular:List<ProviderModel>.from(json["popular"].map((time) => ProviderModel.fromJson(time)))

      );

}
