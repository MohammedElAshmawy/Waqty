import 'package:wqty/home/domain/entities/categories/categories_response.dart';

class CategoriesResponseModel extends CategoriesResponse {
  const CategoriesResponseModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory CategoriesResponseModel.fromJson(Map<String, dynamic> json) =>
      CategoriesResponseModel(
        status: json["status"],
        message: json["message"],
        data: DataModel.fromJson(json["data"]),
      );
}

class DataModel extends Data {
  const DataModel({
    required super.categories,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => DataModel(
        categories: List<CategoryModel>.from(json["category"]
            .map((category) => CategoryModel.fromJson(category))),
      );
}

class CategoryModel extends Category {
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
      image: json["image"]);
}
