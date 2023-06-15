import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/domain/entities/search/search_caregory.dart';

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