
import 'package:equatable/equatable.dart';

class UpdateProfileRequest extends Equatable{
  final String name;
  final String email;
  final String phone;
  final String location;

  const UpdateProfileRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
});

  @override
  List<Object?> get props =>[name,email,phone,location];

}