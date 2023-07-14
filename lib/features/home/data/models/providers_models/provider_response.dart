import 'package:wqty/features/home/data/models/provider_model.dart';
import 'package:wqty/features/home/domain/entities/providers/provider_response.dart';

class ProviderResponseModel extends ProviderResponse {
  const ProviderResponseModel({
    required super.status,
    required super.data,
  });

  factory ProviderResponseModel.fromJson(Map<String, dynamic> json) =>
      ProviderResponseModel(
        status: json["status"],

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


