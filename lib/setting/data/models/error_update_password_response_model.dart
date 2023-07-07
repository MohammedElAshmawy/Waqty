import 'package:wqty/setting/domain/entities/errors/error_response_model_update_password.dart';

class ErrorUpdatePasswordResponseModel extends UpdatePasswordErrorResponse{
  const ErrorUpdatePasswordResponseModel({required super.status, required super.message});

  factory ErrorUpdatePasswordResponseModel.fromJson(Map<String,dynamic> json){
    return ErrorUpdatePasswordResponseModel(
        status: json['status'],
        message:json ['message']
    );
  }
}