import 'package:wqty/nearby/domain/entities/search_Location/providers.dart';
import 'package:wqty/nearby/data/models/search_Location_models/provider_model.dart';

class ProvidersModel extends Providers {
  const ProvidersModel({
    required super.providersSearch,
  });

  factory ProvidersModel.fromJson(Map<String, dynamic> json) => ProvidersModel(
        providersSearch: List<ProviderModel>.from(json["providers"]
            .map((provider) => ProviderModel.fromJson(provider))),
      );
}
