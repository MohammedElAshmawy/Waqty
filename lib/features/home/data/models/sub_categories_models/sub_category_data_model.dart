import 'package:wqty/features/home/data/models/category_model.dart';
import 'package:wqty/features/home/domain/entities/sub_categories/sub_category_data.dart';

class SubCategoryDataModel extends SubCategoryData {
  const SubCategoryDataModel({
    required super.subCategories,
  });

  factory SubCategoryDataModel.fromJson(Map<String, dynamic> json) =>
      SubCategoryDataModel(
        subCategories: List<CategoryModel>.from(json["categories"]
            .map((subCategory) => CategoryModel.fromJson(subCategory))),
      );

  Map<String, dynamic> toJson() => {
        "categories": List<dynamic>.from(
            subCategories.map((x) => (x as CategoryModel).toJson())),
      };
}
