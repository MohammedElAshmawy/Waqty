import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/category.dart';

class SubCategoryData extends Equatable {
  final List<Category> subCategories;

  const SubCategoryData({
    required this.subCategories,
  });

  @override
  List<Object> get props => [subCategories];
}