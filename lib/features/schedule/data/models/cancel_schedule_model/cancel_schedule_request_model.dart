import 'package:wqty/features/schedule/domain/entities/cancel_schedule/cancel_schedule_request.dart';

class CancelScheduleRequestModel extends CancelScheduleRequest {

  const CancelScheduleRequestModel({
    required super.appointmentId,
  });

  Map<String, dynamic> toJson() => {
        "appointment_id": appointmentId,
      };
}
