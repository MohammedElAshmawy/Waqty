import 'package:equatable/equatable.dart';

class Category extends Equatable {

  final int id;
  final String title;
  final int? categoryCounts;
  final String image;

  const Category({
    required this.id,
    required this.title,
    required this.categoryCounts,
    required this.image,

  });

  @override
  List<Object?> get props => [id, title,categoryCounts,image];
}