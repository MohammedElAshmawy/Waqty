import 'package:wqty/features/schedule/domain/entities/appointment.dart';

class AppointmentModel extends Appointment {
  const AppointmentModel({
    required super.id,
    required super.date,
    required super.time,
    required super.status,
    required super.rank,
    required super.current,
    required super.waitingTime,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      AppointmentModel(
        id: json["id"],
        date: json["date"],
        time: json["time"],
        status: json["status"],
        rank: json["rank"],
        current: json["current"],
        waitingTime: json["waiting_time"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "date": date,
        "time": time,
        "status": status,
        "rank": rank,
        "current": current,
        "waiting_time": waitingTime,
      };
}
