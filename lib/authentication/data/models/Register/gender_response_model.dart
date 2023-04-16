
import 'package:wqty/authentication/domain/entities/Register/gender_Response.dart';

class GenderResponseModel extends GenderResponse {
  const GenderResponseModel({
    required super.status,
    required super.message,
  });

  factory GenderResponseModel.fromJson(Map<String, dynamic> json) =>
      GenderResponseModel(
        status: json["status"],
        message: json["message"],
      );
}
