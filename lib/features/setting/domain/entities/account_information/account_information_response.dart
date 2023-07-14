import 'package:equatable/equatable.dart';
import 'package:wqty/features/setting/domain/entities/account_information/account_information_message.dart';

class AccountInformationResponse extends Equatable{
  final bool status;
  final AccountInformationMessage message;

  const AccountInformationResponse({
    required this.status,
    required this.message
  });

  @override
  List<Object?> get props =>[status,message];

}