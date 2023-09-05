import 'package:wqty/features/home/domain/entities/appointment/appointment_response.dart';

class AppointmentResponseModel extends AppointmentResponse {
  const AppointmentResponseModel({
    required super.status,
    required super.message,
    required super.appointmentId,
  });

  factory AppointmentResponseModel.fromJson(Map<String, dynamic> json) =>
      AppointmentResponseModel(
        status: json["status"],
        message: json["message"],
        appointmentId: json["appointment_id"],
      );
}
