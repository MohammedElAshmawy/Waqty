import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/nearby/domain/entities/search_Location/provider.dart';

class ProviderModel extends Provider {
  const ProviderModel({
    required super.id,
    required super.name,
    required super.photo,
    required super.description,
    required super.specialist,
    required super.rate,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
        id: json["id"],
        name: json["name"],

        /// base image
        photo: json["avtar"] == null
            ? ""
            : KApiConstant.searchLocationImageUrl(json["avtar"]),
        description: json["description"],
        specialist: json["specialist"],
        rate: json["avg_rating"] ?? 0,
      );
}
