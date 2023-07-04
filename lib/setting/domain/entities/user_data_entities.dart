import 'package:equatable/equatable.dart';

class GetUserDataEntities extends Equatable{

  final dynamic avatar;
  final String name;
  final String email;
  final String phone;
  final dynamic address;
  final dynamic gender;

  const GetUserDataEntities({
      required this.avatar,
      required this.name,
      required this.email,
      required this.phone,
      required this.address,
      required this.gender});

  @override
  List<Object?> get props => [
    avatar,
    name,
    email,
    phone,
    address,
    gender];


}