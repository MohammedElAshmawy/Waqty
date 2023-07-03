
import 'package:wqty/Settings/domain/entities/errors/error_response_model_update_profile.dart';

class ErrorUpdateProfileResponseModel extends UpdateProfileErrorResponse{
  const ErrorUpdateProfileResponseModel({required super.status, required super.message});

  factory ErrorUpdateProfileResponseModel.fromJson(Map<String,dynamic> json){
    return ErrorUpdateProfileResponseModel(
        status: json['status'],
        message:json ['message']
    );
  }
}