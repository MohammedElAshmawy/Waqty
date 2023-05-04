import 'package:wqty/home/domain/entities/Last_appointment/appointment.dart';

class AppointmentModel extends Appointment {
  const AppointmentModel({
    required super.id,
    required super.name,
    required super.specialist,
    required super.image,
    required super.date,
    required super.time,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      AppointmentModel(
        id: json["id"],
        name: json["name"],

        ///
        specialist: json[""],
        image: json[""],
        date: json["date"],
        time: json["time"],
      );
}
