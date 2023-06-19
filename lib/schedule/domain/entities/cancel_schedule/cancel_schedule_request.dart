import 'package:equatable/equatable.dart';

class CancelScheduleRequest extends Equatable {
  final int appointmentId;

  const CancelScheduleRequest({
    required this.appointmentId,
  });

  @override
  List<Object> get props => [appointmentId];
}
