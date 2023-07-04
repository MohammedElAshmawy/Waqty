import 'package:equatable/equatable.dart';

class UpdatePasswordErrorResponse extends Equatable{
  final bool status;
  final Map<String,dynamic> message;

  const UpdatePasswordErrorResponse({
    required this.status,
    required this.message
});

  @override
  List<Object?> get props =>[status,message];

}