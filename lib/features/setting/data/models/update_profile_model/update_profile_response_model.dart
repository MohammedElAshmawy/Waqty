import 'package:wqty/features/setting/domain/entities/update_profile/update_profile_response.dart';

class UpdateProfileResponseModel extends UpdateProfileResponse {
  const UpdateProfileResponseModel({
    required super.status,
    required super.message,
  });

  factory UpdateProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResponseModel(
      status: json["status"],
      message: json["message"],
    );
  }
}
