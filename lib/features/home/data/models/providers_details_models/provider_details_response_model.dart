
import 'package:wqty/features/home/data/models/providers_details_models/provider_details_data_model.dart';
import 'package:wqty/features/home/domain/entities/providers_details/provide_details_response.dart';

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
  Map<String, dynamic> toJson() => {
    "status":status ,
    "data": (data as ProviderDetailsDataModel).toJson(),
  };

}





