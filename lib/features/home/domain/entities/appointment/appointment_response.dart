import 'package:equatable/equatable.dart';

class AppointmentResponse extends Equatable {
  final bool status;
  final String message;
  final int appointmentId;

  const AppointmentResponse({
    required this.status,
    required this.message,
    required this.appointmentId,
  });

  @override
  List<Object> get props => [status, message, appointmentId];
}
