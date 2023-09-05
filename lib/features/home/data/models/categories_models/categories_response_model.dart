import 'package:wqty/features/home/data/models/categories_models/category_data_model.dart';
import 'package:wqty/features/home/domain/entities/categories/categories_response.dart';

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
        data: CategoryDataModel.fromJson(json["data"]),
      );


  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": (data as CategoryDataModel).toJson(),
  };
}
