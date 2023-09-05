import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';

class AppointmentData extends Equatable {
  final int id;
  final String date;
  final String time;
  final Provider provider;

  const AppointmentData({
    required this.id,
    required this.date,
    required this.time,
    required this.provider,
  });

  @override
  List<Object> get props => [id, date, time];
}
