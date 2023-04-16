import 'package:equatable/equatable.dart';

class CategoriesResponse extends Equatable {
  final bool status;
  final String message;
  final Data data;

  const CategoriesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}

class Data extends Equatable {
  final List<Category> categories;

  const Data({
    required this.categories,
  });

  @override
  List<Object> get props => [categories];
}

class Category extends Equatable {

  final int id;
  final String title;
  final int categoryCounts;
  final String image;

  const Category({
    required this.id,
    required this.title,
    required this.categoryCounts,
    required this.image,

  });

  @override
  List<Object> get props => [id, title,categoryCounts,image];
}
