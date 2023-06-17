import 'package:wqty/schedule/data/models/all_schedules_models/appointment_model.dart';
import 'package:wqty/schedule/data/models/all_schedules_models/provider_model.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule.dart';

class ScheduleModel extends Schedule {
  const ScheduleModel({
    required super.provider,
    required super.appointment,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) => ScheduleModel(
        provider: ProviderModel.fromJson(json["provider"]),
        appointment: AppointmentModel.fromJson(json["appointment"]),
      );
}
