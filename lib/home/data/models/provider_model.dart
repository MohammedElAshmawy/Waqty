import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/home/data/models/providers_details_models/reviews_model.dart';
import 'package:wqty/home/domain/entities/provider.dart';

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
    required super.budget,
    required super.review,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
        id: json["id"],
        name: json["name"],
        specialist: json["specialist"],
        appointmentsCount: json["appointments_count"],
        averageRating: json["avg_rating"],
        photo: KApiConstant.getImageFromApi(json["avtar"]),
        latitude: json["latitude"],
        longitude: json["longitude"],
        description: json["description"],
        budget: json["badget"],
        review: json["ratings"] == null
            ? null
            : List<ReviewsModel>.from(
                json["ratings"].map((x) => ReviewsModel.fromJson(x))),
      );
}
