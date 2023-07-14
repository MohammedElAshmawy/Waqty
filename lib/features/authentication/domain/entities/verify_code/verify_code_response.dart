import 'package:wqty/features/authentication/domain/entities/Register/base_register_response.dart';

class VerifyCodeResponse extends BaseRegisterResponse {
  const VerifyCodeResponse({
    required super.status,
    required super.message,
  });

  @override
  List<Object> get props => [
        super.status,
        super.message,
      ];
}
