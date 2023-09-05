import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/token.dart';

class PersonData extends Equatable {
  final int id;
  final String name;
  final String email;
  final String countryCode;
  final String phone;
  final String? image;
  final String? gender;

  final Token token;

  const PersonData({
    required this.id,
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
    required this.image,
    required this.gender,
    required this.token,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        countryCode,
        phone,
        gender,
        token,
      ];
}
