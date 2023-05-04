import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/login/Login_person.dart';


class Login extends Equatable {
  final bool status;
  final LoginPerson data;

  const Login({
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props => [
        status,
        data,
      ];
}
