import 'package:equatable/equatable.dart';
import 'package:wqty/features/schedule/domain/entities/schedule.dart';

class SchedulesResponse extends Equatable {
  final bool status;
  final List<Schedule> data;

  const SchedulesResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}








