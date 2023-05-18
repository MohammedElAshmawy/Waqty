
import 'package:wqty/home/data/models/providers_details_models/provider_details_data_model.dart';
import 'package:wqty/home/domain/entities/providers_details/provide_details_response.dart';

class ProviderDetailsResponseModel extends ProviderDetailsResponse {

  const ProviderDetailsResponseModel({
    required super.status,
    required super.data,
});

  factory ProviderDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      ProviderDetailsResponseModel(
        status: json["status"],
        data: ProviderDetailsDataModel.fromJson(json["data"]),
      );
}

// class ProviderDetailsDataModel extends ProviderDetailsData {
//
//   const ProviderDetailsDataModel({
//     required super.provider,
//   });
//   factory ProviderDetailsDataModel.fromJson(Map<String, dynamic> json) =>
//       ProviderDetailsDataModel(
//         provider: ProviderModel.fromJson(json["provider"]),
//       );
// }

// class ProviderModel extends Provider {
//
//   const ProviderModel({
//     required super.id,
//     required super.name,
//     required super.specialist,
//     required super.appointmentsCount,
//     required super.averageRating,
//     required super.photo,
//     required super.latitude,
//     required super.longitude,
//     required super.description,
//     required super.review,
//
//   });
//   factory ProviderModel.fromJson(Map<String, dynamic> json) =>
//       ProviderModel(
//         id: json["id"],
//         name: json["name"],
//         specialist:json["specialist"] ,
//         appointmentsCount:json["appointments_count"] ,
//         averageRating:json["avg_rating"] ,
//         photo: json["avtar"],
//         latitude: json["latitude"],
//         longitude:json["longitude"] ,
//         description: json["description"],
//         review: List<ReviewsModel>.from(json["ratings"].map((x) => ReviewsModel.fromJson(x))),
//       );
// }




