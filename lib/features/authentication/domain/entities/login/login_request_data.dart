import 'package:equatable/equatable.dart';

class LoginSendData extends Equatable {
  final String email;
  final String password;

  const LoginSendData({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [
        email,
        password,
      ];
}
