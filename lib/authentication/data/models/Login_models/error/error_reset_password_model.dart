//
// import 'package:wqty/authentication/domain/entities/login/error/error_resetet_password_response.dart';
//
// class ErrorResetPasswordResponseModel
//     extends ErrorResetPasswordResponse {
//   const ErrorResetPasswordResponseModel({
//     required super.status,
//     required super.message,
//   });
//
//   factory ErrorResetPasswordResponseModel.fromJson(
//           Map<String, dynamic> json) =>
//       ErrorResetPasswordResponseModel(
//         status: json["status"],
//         message: MessageModel.fromJson(json["message"]),
//       );
// }
//
// class MessageModel extends Message {
//   const MessageModel({required super.code});
//
//   factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
//         code: List<String>.from(json["code"].map((x) => x)),
//       );
// }
