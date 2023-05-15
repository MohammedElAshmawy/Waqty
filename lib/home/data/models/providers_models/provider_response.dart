import 'package:wqty/home/data/models/provider_model.dart';
import 'package:wqty/home/domain/entities/providers/provider_response.dart';

class ProviderResponseModel extends ProviderResponse {
  const ProviderResponseModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory ProviderResponseModel.fromJson(Map<String, dynamic> json) =>
      ProviderResponseModel(
        status: json["status"],
        message: json["message"],
        data: DataModel.fromJson(json["data"]),
      );
}

class DataModel extends Data {
  const DataModel({
    required super.providers,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => DataModel(
        providers: List<ProviderModel>.from(
          json["providers"].map((provider) => ProviderModel.fromJson(provider)),
        ),
      );
}

// class ProviderModel extends Provider {
//   const ProviderModel({
//     required super.id,
//     required super.name,
//     required super.photo,
//     required super.createdAt,
//     required super.rate,
//   });
//
//   factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
//         id: json["id"],
//         name: json["name"],
//         photo: json["avtar"],
//         createdAt: json["created_at"],
//         rate: json["avg_rating"],
//       );
// }
