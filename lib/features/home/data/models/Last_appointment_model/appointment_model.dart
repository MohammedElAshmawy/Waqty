import 'package:wqty/features/home/data/models/provider_model.dart';
import 'package:wqty/features/home/domain/entities/Last_appointment/appointment.dart';

class AppointmentModel extends AppointmentData {
  const AppointmentModel({
    required super.id,
    required super.date,
    required super.time,
    required super.provider,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      AppointmentModel(
        id: json["id"],
        date: json["date"],
        time: json["time"],
        provider: ProviderModel.fromJson(json["provider"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "date": date,
    "time": time,
    "provider": (provider as ProviderModel).toJson(),
  };
}
