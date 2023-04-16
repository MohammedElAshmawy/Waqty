import 'package:equatable/equatable.dart';

class RegisterRequest extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String countryCode;
  final String phone;
  final String password;

  const RegisterRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.countryCode,
    required this.phone,
    required this.password,
  });

  @override
  List<Object> get props => [
        firstName,
        lastName,
        email,
        countryCode,
        phone,
        password,
      ];
}
