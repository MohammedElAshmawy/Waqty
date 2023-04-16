import 'package:equatable/equatable.dart';

class ProviderTimesResponse extends Equatable {
  final bool status;
  final TimesData data;

  const ProviderTimesResponse({
     required this.status,
     required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

class TimesData extends Equatable {
  final int providerId;
  final DayTimes day;

  const TimesData({
    required this.providerId,
    required this.day,
  });

  @override
  List<Object> get props => [providerId, day];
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
  final int isBooked;

  const Time({
    required this.slotId,
    required this.timeFrom,
    required this.isBooked,
  });

  @override
  List<Object> get props => [slotId, timeFrom, isBooked];
}
