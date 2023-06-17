import 'package:wqty/schedule/domain/entities/all_schedules/appointment.dart';

class AppointmentModel extends Appointment {
  const AppointmentModel({
    required super.id,
    required super.date,
    required super.time,
    required super.status,
    required super.rank,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      AppointmentModel(
        id: json["id"],
        date: json["date"],
        time: json["time"],
        status: json["status"],
        rank: json["rank"],
      );
}
