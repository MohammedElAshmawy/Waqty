import 'package:equatable/equatable.dart';

class ForgetPasswordOrRecentCodeResponse extends Equatable {
  final bool status;
  final String message;
  final ForgetPasswordOrRecentCodeResponseData data;

  const ForgetPasswordOrRecentCodeResponse(
      {required this.status, required this.message, required this.data});

  @override
  List<Object> get props => [status, message, data];
}

class ForgetPasswordOrRecentCodeResponseData extends Equatable {
  final String email;
  final String name;
  final int verifyCode;

  const ForgetPasswordOrRecentCodeResponseData(
      {required this.email, required this.name, required this.verifyCode});

  @override
  List<Object> get props => [email, name, verifyCode];
}
