import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/Last_appointment/appointment.dart';

class LastAppointment extends Equatable {
  final bool status;
  final AppointmentData? appointment;

  const LastAppointment({
    required this.status,
    required this.appointment,
  });

  @override
  List<Object?> get props => [status, appointment];
}
