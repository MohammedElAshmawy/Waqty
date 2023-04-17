import 'package:equatable/equatable.dart';

class AppointmentRequest extends Equatable {
  final int typeOfRequest;
  final String? name;
  final String? countryCode;
  final String? phone;
  final int providerId;
  final String date;
  final String time;
  final String slotId;
  final int examinationType;

  const AppointmentRequest({
    required this.typeOfRequest,
     this.name,
     this.countryCode,
     this.phone,
    required this.providerId,
    required this.date,
    required this.time,
    required this.slotId,
    required this.examinationType,
  });

  @override
  List<Object?> get props =>
      [
        typeOfRequest,
        name,
        countryCode,
        phone,
        providerId,
        date,
        time,
        slotId,
        examinationType,
      ];
}