import 'package:equatable/equatable.dart';

class UpdateProfileErrorResponse extends Equatable{
  final bool status;
  final Map<String,dynamic> message;

  const UpdateProfileErrorResponse({
    required this.status,
    required this.message
  });

  @override
  List<Object?> get props =>[status,message];

}