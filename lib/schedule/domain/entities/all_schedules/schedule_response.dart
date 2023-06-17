import 'package:equatable/equatable.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule.dart';

class ScheduleResponse extends Equatable {
  final bool status;
  final List<Schedule> data;

  const ScheduleResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}








