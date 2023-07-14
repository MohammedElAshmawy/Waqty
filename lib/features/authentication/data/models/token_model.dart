import 'package:wqty/features/authentication/domain/entities/token.dart';

class TokenModel extends Token {
  const TokenModel({
    required super.accessToken,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) => TokenModel(
        accessToken: json["access_token"],
      );
}
