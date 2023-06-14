import 'package:wqty/home/domain/entities/appointment/appointment_request.dart';

class AppointmentRequestModel extends AppointmentRequest {
  const AppointmentRequestModel({
    required super.typeOfRequest,
    super.name,
    super.countryCode,
    super.phone,
    super.gender,
    super.age,
    required super.providerId,
    required super.date,
    required super.time,
    required super.slotId,
    required super.examinationType,
  });

  Map<String, dynamic> toJson() => {
        "type_of_request": typeOfRequest,
        "name": name,
        "country_code": countryCode,
        "phone": phone,
        "age": age,
        "gender": gender,
        "provider_id": providerId,
        "date": date,
        "time": time,
        "slot_id": slotId,
        "examination_type": examinationType,
      };
}
