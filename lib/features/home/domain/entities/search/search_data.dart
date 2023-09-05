import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/category.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';

class SearchData extends Equatable {
  final List<Provider> providersSearch;
  final List<Category> categoriesSearch;

  const SearchData({
    required this.providersSearch,
    required this.categoriesSearch,
  });

  @override
  List<Object> get props => [providersSearch, categoriesSearch];
}