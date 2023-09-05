import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/sub_categories/sub_category_data.dart';

class SubCategoriesResponse extends Equatable {
  final bool status;
  final String message;
  final SubCategoryData data;

  const SubCategoriesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}
