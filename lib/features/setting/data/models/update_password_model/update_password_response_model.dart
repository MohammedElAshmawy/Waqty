import 'package:wqty/features/setting/domain/entities/update_password/update_password_response.dart';

class UpdatePasswordResponseModel extends UpdatePasswordResponse {
  const UpdatePasswordResponseModel({
    required super.status,
    required super.message,
  });

  factory UpdatePasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return UpdatePasswordResponseModel(
      status: json['status'],
      message: json['message'],
    );
  }
}
