import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/categories/category_data.dart';

class CategoriesResponse extends Equatable {
  final bool status;
  final String message;
  final CategoryData data;

  const CategoriesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}
