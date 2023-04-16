import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';

class ProviderTimesResponseModel extends ProviderTimesResponse {
  const ProviderTimesResponseModel({
    required super.status,
    required super.data,
  });
  factory ProviderTimesResponseModel.fromJson(Map<String, dynamic> json) =>
      ProviderTimesResponseModel(
        status: json["status"],
        data: TimesDataModel.fromJson(json["data"]),
      );
}

class TimesDataModel extends TimesData {
  const TimesDataModel({
    required super.providerId,
    required super.day,
  });
  factory TimesDataModel.fromJson(Map<String, dynamic> json) =>
      TimesDataModel(
        providerId: json["provider_id"],
        day: DayTimesModel.fromJson(json["day"]),
      );
}

class DayTimesModel extends DayTimes {
  const DayTimesModel({
    required super.morning,
    required super.afternoon,
    required super.evening,
  });
  factory DayTimesModel.fromJson(Map<String, dynamic> json) =>
      DayTimesModel(
        morning: json["Morning"] == null ? null : List<TimeModel>.from(
            json["Morning"].map((time) => TimeModel.fromJson(time))),
        afternoon: json["Afternoon"] == null ? null : List<TimeModel>.from(
            json["Afternoon"].map((time) => TimeModel.fromJson(time))),
        evening: json["evening"] == null ? null : List<TimeModel>.from(
            json["evening"].map((time) => TimeModel.fromJson(time))),
      );
}

class TimeModel extends Time {
  const TimeModel({
    required super.slotId,
    required super.timeFrom,
    required super.isBooked,
  });
  factory TimeModel.fromJson(Map<String, dynamic> json) =>
      TimeModel(
        slotId: json["slot_id"],
        timeFrom: json["from"],
        isBooked: json["booked"],
      );

}
