import 'package:wqty/features/home/data/models/sub_categories_models/sub_category_data_model.dart';
import 'package:wqty/features/home/domain/entities/sub_categories/sub_categories_response.dart';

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
        data: SubCategoryDataModel.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": (data as SubCategoryDataModel).toJson(),
  };

}
