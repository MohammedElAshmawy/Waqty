// import 'package:wqty/authentication/domain/entities/Register/errors/error_register_response.dart';
//
// class ErrorRegisterResponseModel extends ErrorRegisterResponse {
//   const ErrorRegisterResponseModel({
//     required super.status,
//     required super.message,
//   });
//
//   factory ErrorRegisterResponseModel.fromJson(Map<String, dynamic> json) =>
//       ErrorRegisterResponseModel(
//         status: json["status"],
//         message: MessageModel.fromJson(json["message"]),
//       );
// }
//
// class MessageModel extends Message {
//   MessageModel({
//     required super.email,
//   });
//
//   factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
//         email: List<String>.from(json["email"].map((x) => x)),
//       );
// }
