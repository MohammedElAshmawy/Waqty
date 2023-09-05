import 'package:wqty/features/schedule/data/models/appointment_model.dart';
import 'package:wqty/features/schedule/data/models/provider_model.dart';
import 'package:wqty/features/schedule/domain/entities/schedule.dart';

class ScheduleModel extends Schedule {
  const ScheduleModel({
    required super.provider,
    required super.appointment,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) => ScheduleModel(
        provider: ProviderModel.fromJson(json["provider"]),
        appointment: AppointmentModel.fromJson(json["appointment"]),
      );

  Map<String, dynamic> toJson() => {
        "provider": (provider as ProviderModel).toJson(),
        "appointment": (appointment as AppointmentModel).toJson(),
      };
}
