import 'package:wqty/features/home/data/models/provider_model.dart';
import 'package:wqty/features/home/domain/entities/providers_details/provider_details_data.dart';

class ProviderDetailsDataModel extends ProviderDetailsData {
  const ProviderDetailsDataModel({
    required super.provider,
  });

  factory ProviderDetailsDataModel.fromJson(Map<String, dynamic> json) =>
      ProviderDetailsDataModel(
        provider: ProviderModel.fromJson(json["provider"]),
      );

  Map<String, dynamic> toJson() => {
        "provider": (provider as ProviderModel).toJson(),
      };
}
