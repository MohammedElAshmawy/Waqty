import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/login/Login_Response.dart';


class DataLogin extends Equatable {
  final bool status;
  final LoginResponse data;

  const DataLogin({
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props => [
        status,
        data,
      ];
}
