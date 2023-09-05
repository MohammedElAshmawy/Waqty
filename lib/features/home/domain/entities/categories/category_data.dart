import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/category.dart';

class CategoryData extends Equatable {
  final List<Category> categories;

  const CategoryData({
    required this.categories,
  });

  @override
  List<Object> get props => [categories];
}