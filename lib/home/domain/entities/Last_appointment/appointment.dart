import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  final int id;
  final String name;
  final String specialist;
  final String image;
  final String date;
  final String time;

  const Appointment({
    required this.id,
    required this.name,
    required this.specialist,
    required this.image,
    required this.date,
    required this.time,
  });

  @override
  List<Object> get props => [id, name, specialist, image, date, time];
}
