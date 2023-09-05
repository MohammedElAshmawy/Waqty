import 'package:wqty/features/home/domain/entities/popular_provider/popular_request.dart';

class PopularRequestModel extends PopularRequest {

  const PopularRequestModel({required super.latitude, required super.longitude});

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
  };
}
