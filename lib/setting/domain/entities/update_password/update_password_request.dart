import 'package:equatable/equatable.dart';

class UpdatePasswordRequest extends Equatable{
  final String oldPassword;
  final String newPassword;
  final String confirmationPassword;

 const UpdatePasswordRequest({
   required this.oldPassword,
   required this.newPassword,
   required this.confirmationPassword});

  @override
  List<Object?> get props =>[oldPassword,newPassword,confirmationPassword];

}