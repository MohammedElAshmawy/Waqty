import 'package:equatable/equatable.dart';
import 'package:wqty/home/domain/entities/provider.dart';
import 'package:wqty/home/domain/entities/search/search_caregory.dart';

class SearchData extends Equatable {
  final List<Provider> providersSearch;
  final List<SearchCategory> categoriesSearch;

  const SearchData({
    required this.providersSearch,
    required this.categoriesSearch,
  });

  @override
  List<Object> get props => [providersSearch, categoriesSearch];
}