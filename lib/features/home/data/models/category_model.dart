import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/features/home/domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.title,
    required super.categoryCounts,
    required super.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
      id: json["id"],
      title: json["title"],
      categoryCounts: json["cats_count"],
      image:EndPoints.getImageFromApi( json["image"])!);


  Map<String, dynamic>  toJson() => {
    "id": id,
    "title": title,
    "cats_count": categoryCounts,
    "image": EndPoints.getImageFromShared(image),
  };

}
