import 'package:wqty/setting/domain/entities/update_password_response.dart';

class UpdatePasswordResponseModel extends UpdatePasswordResponse{
  UpdatePasswordResponseModel({required super.status, required super.message});

  factory UpdatePasswordResponseModel.fromJson (Map<String,dynamic> json){
    return UpdatePasswordResponseModel(
        status: json['status'],
        message: json['message']
    );
  }
}