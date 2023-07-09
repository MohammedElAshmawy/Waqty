
import 'package:equatable/equatable.dart';

class UserReviewData extends Equatable {
 final int id;
 final String name;
  final String photo;

  const UserReviewData({
    required this.id,
    required this.name,
    required this.photo,
  });

  @override
  List<Object?> get props => [id,name,photo];


  //
  // factory User.fromJson(Map<String, dynamic> json) => User(
  //   id: json["id"],
  //   name: json["name"],
  //   avtar: json["avtar"],
  // );
  //
  // Map<String, dynamic> toJson() => {
  //   "id": id,
  //   "name": name,
  //   "avtar": avtar,
  // };
}