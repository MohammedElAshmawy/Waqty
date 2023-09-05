import 'package:wqty/features/schedule/data/models/schedule_model.dart';
import 'package:wqty/features/schedule/domain/entities/schedules/schedules_response.dart';

class SchedulesResponseModel extends SchedulesResponse {
  const SchedulesResponseModel({
    required super.status,
    required super.data,
  });

  factory SchedulesResponseModel.fromJson(Map<String, dynamic> json) =>
      SchedulesResponseModel(
          status: json["status"],
          data: List<ScheduleModel>.from(
            json["data"].map((schedule) => ScheduleModel.fromJson(schedule)),
          ));

  Map<String, dynamic> toJson() => {
        "status": status,
        "data":
            List<dynamic>.from(data.map((x) => (x as ScheduleModel).toJson())),
      };
}
