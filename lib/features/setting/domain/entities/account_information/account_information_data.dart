import 'package:equatable/equatable.dart';

class AccountInformationData extends Equatable {
  final int id;
  final String? photo;
  final String name;
  final String email;
  final String phone;
  final String? address;
  final int? gender;

  const AccountInformationData({
    required this.id,
    required this.photo,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.gender,
  });

  @override
  List<Object?> get props => [id,photo, name, email, phone, address, gender];
}
