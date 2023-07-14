import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/features/home/domain/entities/category.dart';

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
      image:KApiConstant.getImageFromApi( json["image"]));
}
