import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/features/schedule/domain/entities/provider.dart';


class ProviderModel extends Provider {
  const ProviderModel({
    required super.id,
    required super.name,
    required super.image,
    required super.specialist,
    required super.rate,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
        id: json["id"],
        name: json["name"],
        image: EndPoints.getImageFromApi(json["avtar"]),
        specialist: json["specialization"],
        rate: json["rating"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "avtar": EndPoints.getImageFromShared(image),
        "specialization": specialist,
        "rating": rate,
      };
}
