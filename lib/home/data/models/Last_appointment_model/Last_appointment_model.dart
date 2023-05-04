import 'package:wqty/home/data/models/Last_appointment_model/appointment_model.dart';
import 'package:wqty/home/domain/entities/Last_appointment/Last_appointment.dart';

class LastAppointmentModel extends LastAppointment {
  const LastAppointmentModel({
    required super.status,
    required super.appointment,
  });

  factory LastAppointmentModel.fromJson(Map<String, dynamic> json) =>
      LastAppointmentModel(
        status: json["status"],
        appointment: AppointmentModel.fromJson(json["data"]),
      );
}
