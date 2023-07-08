
import 'package:equatable/equatable.dart';

class UpdateProfileRequest extends Equatable{
  final String? name;
  final String? email;
  final String? phone;
  final String? location;
  final String? photo;

  const UpdateProfileRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.photo,
});

  @override
  List<Object?> get props =>[name,email,phone,location,photo];

}