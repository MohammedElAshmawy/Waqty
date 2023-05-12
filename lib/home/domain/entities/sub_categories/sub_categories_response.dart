import 'package:equatable/equatable.dart';

class SubCategoriesResponse extends Equatable {
  final bool status;
  final String message;
  final Data data;

  const SubCategoriesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}

class Data extends Equatable {
  final List<SubCategory> subCategories;

  const Data({
    required this.subCategories,
  });

  @override
  List<Object> get props => [subCategories];
}

class SubCategory extends Equatable {

  final int id;
  final String title;
  final int categoryCounts;
  final String image;
  ///photo

  const SubCategory({
    required this.id,
    required this.title,
    required this.categoryCounts,
    required this.image,
  });

  @override
  List<Object> get props => [id, title,categoryCounts,image];
}
