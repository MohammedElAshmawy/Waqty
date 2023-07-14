import 'package:wqty/features/authentication/domain/entities/Register/base_register_response.dart';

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
