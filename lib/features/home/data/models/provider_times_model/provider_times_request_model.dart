import 'package:wqty/features/home/domain/entities/provider_times/provider_times_request.dart';

class ProviderTimesRequestModel extends ProviderTimesRequest {
  const ProviderTimesRequestModel({
    required super.providerId,
    required super.date,
  });

  Map<String, dynamic> toJson() => {
        "provider_id": providerId,
        "date": date,
      };
}
