import 'package:equatable/equatable.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/appointment.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/provider.dart';

class Schedule extends Equatable {
  final Provider provider;
  final Appointment appointment;

  const Schedule({
    required this.provider,
    required this.appointment,
  });

  @override
  List<Object> get props => [provider, appointment];
}