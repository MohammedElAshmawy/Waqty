import 'package:equatable/equatable.dart';
import 'package:wqty/authentication/domain/entities/token.dart';

class RegisterResponse extends Equatable {
  final int id;
  final String name;
  final String email;
  final String countryCode;
  final String phone;
  final String? gender;
  final Token token;

  const RegisterResponse({
    required this.id,
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
    this.gender,
    required this.token,
  });

  @override
  List<Object?> get props =>
      [id, name, email, countryCode, phone, gender, token,];

}
