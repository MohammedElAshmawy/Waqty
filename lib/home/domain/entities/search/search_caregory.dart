import 'package:equatable/equatable.dart';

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