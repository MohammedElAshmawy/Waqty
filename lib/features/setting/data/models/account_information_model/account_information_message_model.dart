import 'package:wqty/features/setting/data/models/account_information_model/account_information_data_model.dart';
import 'package:wqty/features/setting/domain/entities/account_information/account_information_message.dart';

class AccountInformationMessageModel extends AccountInformationMessage {

  const AccountInformationMessageModel({
    required super.user,
});
  factory AccountInformationMessageModel.fromJson(Map<String, dynamic> json) =>
      AccountInformationMessageModel(
        user: AccountInformationDataModel.fromJson(json["user"]),
      );
}
