import 'package:wqty/features/home/domain/entities/providers_details/service.dart';

class ProviderServiceModel extends ProviderService {
  const ProviderServiceModel({
    required super.id,
    required super.providerId,
    required super.title,
    required super.price,
  });

  factory ProviderServiceModel.fromJson(Map<String, dynamic> json) =>
      ProviderServiceModel(
        id: json["id"],
        providerId: json["provider_id"],
        title: json["title"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "provider_id": providerId,
        "title": title,
        "price": price,
      };
}
