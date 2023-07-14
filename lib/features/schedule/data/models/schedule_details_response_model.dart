import 'package:wqty/features/schedule/data/models/schedule_model.dart';
import 'package:wqty/features/schedule/domain/entities/schedule_details_response.dart';

class ScheduleDetailsResponseModel extends ScheduleDetailsResponse {
  const ScheduleDetailsResponseModel({
    required super.status,
    required super.data,
  });

  factory ScheduleDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      ScheduleDetailsResponseModel(
        status: json["status"],
        data: ScheduleModel.fromJson(json["data"]),
      );
}
