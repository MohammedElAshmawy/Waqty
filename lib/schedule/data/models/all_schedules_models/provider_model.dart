import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/provider.dart';

class ProviderModel extends Provider {
  const ProviderModel({
    required super.name,
    required super.image,
    required super.specialist,
    required super.rate,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
        name: json["name"],
        image: KApiConstant.getImageFromApi(json["avtar"]),
        specialist: json["specialization"],
        rate: json["rating"] ?? 0,
      );
}
