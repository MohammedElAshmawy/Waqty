import 'package:wqty/schedule/data/models/all_schedules_models/schedule_model.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule_response.dart';

class ScheduleResponseModel extends ScheduleResponse {
  const ScheduleResponseModel({
    required super.status,
    required super.data,
  });

  factory ScheduleResponseModel.fromJson(Map<String, dynamic> json) =>
      ScheduleResponseModel(
          status: json["status"],
          data: List<ScheduleModel>.from(
            json["data"].map((schedule) => ScheduleModel.fromJson(schedule)),
          ));
}
