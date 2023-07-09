import 'package:equatable/equatable.dart';
import 'package:wqty/setting/domain/entities/reviews/review_user_data.dart';

class UserReviews extends Equatable{
  final int id;
  final double rate;
  final String feedback;
  final String createdAt;
  final UserReviewData user;

  const UserReviews({
    required this.id,
    required this.rate,
    required this.feedback,
    required this.createdAt,
    required this.user,
  });

  @override
  List<Object?> get props =>[id,rate,feedback,createdAt,user];

  //
  // factory Review.fromJson(Map<String, dynamic> json) => Review(
  //   id: json["id"],
  //   userId: json["user_id"],
  //   providerId: json["provider_id"],
  //   rate: json["rate"],
  //   feedback: json["feedback"],
  //   createdAt: DateTime.parse(json["created_at"]),
  //   updatedAt: DateTime.parse(json["updated_at"]),
  //   user: User.fromJson(json["user"]),
  // );
  //
  // Map<String, dynamic> toJson() => {
  //   "id": id,
  //   "user_id": userId,
  //   "provider_id": providerId,
  //   "rate": rate,
  //   "feedback": feedback,
  //   "created_at": createdAt.toIso8601String(),
  //   "updated_at": updatedAt.toIso8601String(),
  //   "user": user.toJson(),
  // };
}
