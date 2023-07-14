import 'package:wqty/features/setting/domain/entities/update_password/update_password_request.dart';

class UpdatePasswordRequestModel extends UpdatePasswordRequest{
  const UpdatePasswordRequestModel({
    required super.oldPassword,
    required super.newPassword,
    required super.confirmationPassword});


  Map<String,dynamic> toJson()=>{
    "oldPassword": oldPassword,
    "newPassword": newPassword,
    "passwordConfirmation": confirmationPassword,
  };
}