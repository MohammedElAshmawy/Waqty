import 'package:equatable/equatable.dart';
import 'package:wqty/setting/domain/entities/reviews/reviews_user_data.dart';

class AllReviewsResponse extends Equatable {
  final bool status;
  final ReviewsUserData data;

  const AllReviewsResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props =>[status,data];

  //
  // factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
  //   status: json["status"],
  //   data: Data.fromJson(json["data"]),
  // );
  //
  // Map<String, dynamic> toJson() => {
  //   "status": status,
  //   "data": data.toJson(),
  // };
}
