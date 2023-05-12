
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/domain/entities/sub_categories/sub_categories_response.dart';

class SubCategoriesResponseModel extends SubCategoriesResponse {
  const SubCategoriesResponseModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory SubCategoriesResponseModel.fromJson(Map<String, dynamic> json) =>
      SubCategoriesResponseModel(
        status: json["status"],
        message: json["message"],
        data: DataModel.fromJson(json["data"]),
      );
}

class DataModel extends Data {
  const DataModel({
    required super.subCategories,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => DataModel(
        subCategories: List<CategoryModel>.from(json["categories"]
            .map((SubCategory) => CategoryModel.fromJson(SubCategory))),
      );
}

class CategoryModel extends SubCategory {
  ///
  const CategoryModel({
    required super.id,
    required super.title,
    required super.categoryCounts,
    required super.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        id: json["id"],
        title: json["title"],
        categoryCounts: json["cats_count"],
        image: KApiConstant.subCategoryImage(json["image"]),
      );
}
