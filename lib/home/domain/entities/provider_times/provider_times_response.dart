import 'package:equatable/equatable.dart';

class ProviderTimesResponse extends Equatable {
  final bool status;
  final DayTimes data;

  const ProviderTimesResponse({
     required this.status,
     required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

class DayTimes extends Equatable {
  final List<Time>? morning;
  final List<Time>? afternoon;
  final List<Time>? evening;

  const DayTimes({
   required this.morning,
   required this.afternoon,
   required this.evening,
  });

  @override
  List<Object?> get props => [morning, afternoon, evening];
}

class Time extends Equatable {
  final int slotId;
  final String timeFrom;
  final String timeTo;
  final int isBooked;

  const Time({
    required this.slotId,
    required this.timeFrom,
    required this.timeTo,
    required this.isBooked,
  });

  @override
  List<Object> get props => [slotId, timeFrom, isBooked,timeTo];
}
