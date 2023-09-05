
import 'package:wqty/features/home/data/models/category_model.dart';
import 'package:wqty/features/home/domain/entities/categories/category_data.dart';

class CategoryDataModel extends CategoryData {
  const CategoryDataModel({
    required super.categories,
  });

  factory CategoryDataModel.fromJson(Map<String, dynamic> json) => CategoryDataModel(
        categories: List<CategoryModel>.from(json["category"]
            .map((category) => CategoryModel.fromJson(category))),
      );

  Map<String, dynamic> toJson() => {
    "category": List<dynamic>.from(categories.map((x) => (x as CategoryModel).toJson())),
  };
}
