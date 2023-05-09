
import 'package:wqty/authentication/domain/entities/Register/base_Register_Response.dart';

class GenderResponse extends BaseRegisterResponse {
  const GenderResponse({
    required super.status,
    required super.message,
  });

  @override
  List<Object> get props => [
        super.status,
        super.message,
      ];
}
