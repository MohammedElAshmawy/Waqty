
import 'package:wqty/authentication/domain/entities/Register/base_Register_Response.dart';
import 'package:wqty/authentication/domain/entities/person_data.dart';
class DataRegister extends BaseRegisterResponse  {
  final int verifyCode;
  final PersonData user;

  const DataRegister({
    required super.status,
    required super.message,
    required this.verifyCode,
    required this.user,
  });

  @override
  List<Object> get props => [
        super.status,
        super.message,
        verifyCode,
        user,
      ];
}
