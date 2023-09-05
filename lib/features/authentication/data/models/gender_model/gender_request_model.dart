import 'package:wqty/features/authentication/domain/entities/gender/gender_request.dart';

class GenderRequestModel extends GenderRequest {
  const GenderRequestModel({
    required super.gender,
  });

  Map<String, dynamic> toJson() => {
        "gender": gender,
      };
}
