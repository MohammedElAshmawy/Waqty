import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/Token.dart';

class LoginResponse extends Equatable {
  final int id;
  final String name;
  final String email;
  final String countryCode;
  final String phone;
  final Token token;

  const LoginResponse({
    required this.id,
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
    required this.token,
  });

  @override
  List<Object> get props => [id, name, email, countryCode, phone, token];
}
