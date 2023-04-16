
import 'package:wqty/authentication/domain/entities/Register/gender_Request.dart';

class GenderRequestModel extends GenderRequest {
  const GenderRequestModel({
    required super.gender,
  });
  Map<String, dynamic> toJson() =>{
    "gender":gender,
  };
}
