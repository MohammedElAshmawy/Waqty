import 'package:equatable/equatable.dart';
import 'package:wqty/features/setting/domain/entities/account_information/account_information_data.dart';

class AccountInformationMessage extends Equatable {
  final AccountInformationData user;

  const AccountInformationMessage({required this.user});

  @override
  List<Object> get props => [user];
}
