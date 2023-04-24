import 'package:wqty/home/domain/entities/providers_details/provide_details_response.dart';

class ProviderDetailsResponseModel extends ProviderDetailsResponse {

  const ProviderDetailsResponseModel({
    required super.status,
    required super.data,
});

  factory ProviderDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      ProviderDetailsResponseModel(
        status: json["status"],
        data: DataModel.fromJson(json["data"]),
      );
}

class DataModel extends Data {

  const DataModel({
    required super.provider,
  });
  factory DataModel.fromJson(Map<String, dynamic> json) =>
      DataModel(
        provider: ProviderModel.fromJson(json["provider"]),
      );
}

class ProviderModel extends Provider {

  const ProviderModel({
    required super.id,
    required super.name,
    required super.specialist,
    required super.appointmentsCount,
    required super.averageRating,
    required super.photo,
    required super.latitude,
    required super.longitude,
    required super.description,
    required super.review,

  });
  factory ProviderModel.fromJson(Map<String, dynamic> json) =>
      ProviderModel(
        id: json["id"],
        name: json["name"],
        specialist:json["specialist"] ,
        appointmentsCount:json["appointments_count"] ,
        averageRating:json["avg_rating"] ,
        photo: json["avtar"],
        latitude: json["latitude"],
        longitude:json["longitude"] ,
        description: json["description"],
        review: List<RatingModel>.from(json["ratings"].map((x) => RatingModel.fromJson(x))),
      );
}

class RatingModel extends Rating {
  ///
  const RatingModel({
    required super.id,
    required super.providerId,
    required super.rate,
    required super.review,
    required super.recommended,
    required super.user,
    required super.createdAt,
  });
  factory RatingModel.fromJson(Map<String, dynamic> json) =>
      RatingModel(
        id:json["id"],
        providerId: json["provider_id"],
        rate: json["rate"],
        review:json["review"],
        recommended: json["recommended"],
        user: UserRatingModel.fromJson(json["user"]),
        createdAt: json["created_at"],
      );
}

class UserRatingModel extends UserRating {
  const UserRatingModel({
    required super.id,
    required super.name,
    required super.photo,
  });
  factory UserRatingModel.fromJson(Map<String, dynamic> json) =>
      UserRatingModel(
        id: json["id"],
        name: json["name"],
        photo:json["avtar"] ,
      );
}
