import 'package:wqty/features/setting/data/models/account_information_model/account_information_message_model.dart';
import 'package:wqty/features/setting/domain/entities/account_information/account_information_response.dart';

class AccountInformationResponseModel extends AccountInformationResponse {
  const AccountInformationResponseModel(
      {required super.status, required super.message});

  factory AccountInformationResponseModel.fromJson(Map<String, dynamic> json) =>
      AccountInformationResponseModel(
        status: json["status"],
        message: AccountInformationMessageModel.fromJson(json["message"]),
      );
}
