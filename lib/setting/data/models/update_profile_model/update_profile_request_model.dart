import 'package:wqty/setting/domain/entities/update_profile/update_profile_request.dart';

class UpdateProfileRequestModel extends UpdateProfileRequest {
  const UpdateProfileRequestModel({
    required super.name,
    required super.email,
    required super.phone,
    required super.location,
    required super.photo,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "email": email,
        "phone": phone,
        "address": location,
        "photo": photo,
      };
}
