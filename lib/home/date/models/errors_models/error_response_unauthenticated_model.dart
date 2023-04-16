

import 'package:wqty/home/domain/entities/errors/error_response_unauthenticated.dart';

class ErrorResponseModel extends ErrorResponse {

  const ErrorResponseModel({
    required super.message,
  });

  factory ErrorResponseModel.fromJson(Map<String, dynamic> json) =>ErrorResponseModel(
    message: json["message"],
  );
}


