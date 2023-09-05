import 'package:equatable/equatable.dart';
import 'package:wqty/features/schedule/domain/entities/appointment.dart';
import 'package:wqty/features/schedule/domain/entities/provider.dart';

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