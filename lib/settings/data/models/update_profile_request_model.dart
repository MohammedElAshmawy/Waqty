
import 'package:wqty/settings/domain/entities/update_profile_request.dart';

class UpdateProfileRequestModel extends UpdateProfileRequest{
  UpdateProfileRequestModel({
    required super.name,
    required super.email,
    required super.phone,
    required super.location,
    });


     Map<String,dynamic> toJson()=>{
       "name":name,
       "email":email,
       "phone":phone,
       "address":location,

     };

}