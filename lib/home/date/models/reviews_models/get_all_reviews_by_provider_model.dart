//
//
//
// import 'package:waqty/home/domain/entities/reviews_by_provider/get_all_reviews_by_provider.dart';
//
// class AllReviewsResponseModel extends AllReviewsResponse {
//   const AllReviewsResponseModel({
//     required super.data});
//
//   factory AllReviewsResponseModel.fromJson(Map<String, dynamic> json) =>
//       AllReviewsResponseModel(
//         data: List<ReviewModel>.from(json["data"].map((x)=>ReviewModel.fromJson(x))),
//       );
//
// }
//
// class ReviewModel extends Review {
//   const ReviewModel({
//     required super.id,
//     required super.review,
//     required super.rate,
//     required super.createdAt,
//     required super.user,
//   });
//
//   factory ReviewModel.fromJson(Map<String, dynamic> json) =>
//       ReviewModel(
//         id: json["id"],
//         review: json["review"],
//         rate: json["rate"],
//         createdAt: json["created_at"],
//         user: UserModel.fromJson(json["user"]),
//       );
//
// }
//
// class UserModel extends User {
//   const UserModel({
//     required super.id,
//     required super.name,
//     required super.photo,
//   });
//
//   factory UserModel.fromJson(Map<String, dynamic> json) =>
//       UserModel(
//         id: json["id"],
//         name: json["name"],
//         photo: json["avtar"],
//       );
//
// }
