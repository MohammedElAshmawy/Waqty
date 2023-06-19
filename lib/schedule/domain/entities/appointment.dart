import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  final int id;
  final String date;
  final String time;
  final int status;
  final int rank;
  final int? current;
  final int? waitingTime;

  const Appointment({
    required this.id,
    required this.date,
    required this.time,
    required this.status,
    required this.rank,
    required this.current,
    required this.waitingTime,
  });

  @override
  List<Object?> get props => [id, date, time, status, rank, current,waitingTime];
}