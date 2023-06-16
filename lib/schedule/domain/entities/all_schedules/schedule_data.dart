import 'package:equatable/equatable.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule.dart';

class ScheduleData extends Equatable {
  final List<Schedule> status;

  const ScheduleData({
    required this.status,
  });

  @override
  List<Object> get props => [status];
}