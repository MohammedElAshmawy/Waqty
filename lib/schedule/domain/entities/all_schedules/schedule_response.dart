import 'package:equatable/equatable.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule_data.dart';

class ScheduleResponse extends Equatable {
  final bool status;
  final ScheduleData data;

  const ScheduleResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}








