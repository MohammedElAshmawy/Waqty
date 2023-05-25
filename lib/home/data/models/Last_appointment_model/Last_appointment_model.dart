import 'package:wqty/home/data/models/Last_appointment_model/appointment_model.dart';
import 'package:wqty/home/domain/entities/Last_appointment/Last_appointment.dart';

class LastAppointmentModel extends LastAppointment {
  const LastAppointmentModel({
    required super.status,
    required super.appointment,
  });

  factory LastAppointmentModel.fromJson(Map<String, dynamic> json) {
    // print(json["data"].toString()==[].toString());
    return  LastAppointmentModel(
      status: json["status"],
      appointment: json["data"].toString()==[].toString()?null:AppointmentModel.fromJson(json["data"]),
    );
  }

}
