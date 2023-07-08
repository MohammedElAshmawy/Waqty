import 'package:equatable/equatable.dart';

class UpdateProfileResponse extends Equatable{
  final bool status;
  final String message;

  const UpdateProfileResponse({
    required this.status,
    required this.message
  });

  @override
  List<Object?> get props =>[status,message];

}
///
/// email