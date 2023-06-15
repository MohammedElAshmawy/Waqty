import 'package:equatable/equatable.dart';
import 'package:wqty/home/domain/entities/provider.dart';

class SearchResponse extends Equatable {
  final bool status;
  final SearchData data;

  const SearchResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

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

// class SearchProvider extends Equatable {
//   final int id;
//   final String name;
//   final String photo;
//   final String specialist;
//   final String createdAt;
//   final int clientTime;
//   final double padget;
//   ///
//   final dynamic rate;
//
//   const SearchProvider({
//     required this.id,
//     required this.name,
//     required this.photo,
//     required this.specialist,
//     required this.createdAt,
//     required this.clientTime,
//     required this.padget,
//     required this.rate,
//   });
//
//   @override
//   List<Object?> get props =>
//       [id, name, photo, specialist, createdAt, clientTime, padget, rate,];
//
// }

class SearchCategory extends Equatable {
  final int id;
  final String categoryName;
  final String photo;


  const SearchCategory({
    required this.id,
    required this.photo,
    required this.categoryName,
  });

  @override
  List<Object> get props =>
      [id, categoryName, photo,];

}