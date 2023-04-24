import 'package:wqty/Settings/domain/entities/update_password_request.dart';

class UpdatePasswordRequestModel extends UpdatePasswordRequest{
  UpdatePasswordRequestModel({
    required super.oldPassword,
    required super.newPassword,
    required super.confirmationPassword});


  Map<String,dynamic> toJson()=>{
    "oldPassword": oldPassword,
    "newPassword": newPassword,
    "passwordConfirmation": confirmationPassword,
  };
}