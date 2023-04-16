import 'package:equatable/equatable.dart';

class VerifyCodeRequest extends Equatable {
  final String verifyCode;

  const VerifyCodeRequest({
    required this.verifyCode,
  });

  @override
  List<Object> get props => [
    verifyCode,
  ];
}
