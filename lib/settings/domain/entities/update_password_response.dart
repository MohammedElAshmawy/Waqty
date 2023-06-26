import 'package:equatable/equatable.dart';

class UpdatePasswordResponse extends Equatable{
  final bool status;
  final dynamic message;

  const UpdatePasswordResponse({
    required this.status,
    required this.message
});

  @override
  List<Object?> get props =>[status,message];

}