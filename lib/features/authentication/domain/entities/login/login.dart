import 'package:equatable/equatable.dart';
import 'package:wqty/features/authentication/domain/entities/person_data.dart';

class Login extends Equatable {
  final bool status;
  final PersonData data;

  const Login({
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props => [
        status,
        data,
      ];
}
