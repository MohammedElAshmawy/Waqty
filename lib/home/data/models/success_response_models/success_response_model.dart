import 'package:wqty/home/domain/entities/success_response/success_response.dart';

class SuccessResponseModel extends SuccessResponse {
  const SuccessResponseModel({
    required super.status,
    required super.message,
  });

  factory SuccessResponseModel.fromJson(Map<String, dynamic> json) =>
      SuccessResponseModel(
        status: json["status"],
        message: json["message"],
      );
}
