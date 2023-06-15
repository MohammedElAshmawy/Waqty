import 'package:wqty/home/data/models/provider_model.dart';
import 'package:wqty/home/data/models/search_models/search_category_model.dart';
import 'package:wqty/home/domain/entities/search/search_data.dart';

class SearchDataModel extends SearchData {
  const SearchDataModel({
    required super.providersSearch,
    required super.categoriesSearch,
  });

  factory SearchDataModel.fromJson(Map<String, dynamic> json) =>
      SearchDataModel(
        providersSearch: List<ProviderModel>.from(json["providers"]
            .map((provider) => ProviderModel.fromJson(provider))),
        categoriesSearch: List<SearchCategoryModel>.from(json["category"]
            .map((category) => SearchCategoryModel.fromJson(category))),
      );
}
