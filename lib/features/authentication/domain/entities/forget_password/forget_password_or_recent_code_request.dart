import 'package:equatable/equatable.dart';

class ForgetPasswordOrRecentCodeRequest extends Equatable {
  final String email;

  const ForgetPasswordOrRecentCodeRequest({required this.email});

  @override
  List<Object> get props => [email];
}
