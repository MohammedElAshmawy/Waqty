import 'package:wqty/features/schedule/domain/entities/cancel_schedule/canceled_schedule_response.dart';

class CancelScheduleResponseModel extends CancelScheduleResponse {
  const CancelScheduleResponseModel({
    required super.status,
    required super.message,
    required super.appointmentId,
  });

  factory CancelScheduleResponseModel.fromJson(Map<String, dynamic> json) =>
      CancelScheduleResponseModel(
        status: json["status"],
        message: json["message"],
        appointmentId: json["appointment_id"],
      );
}
