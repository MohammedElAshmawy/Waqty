import 'package:equatable/equatable.dart';

class GetReviewData  extends Equatable{
  final int id;
  final int userID;
  final int rate;
  final String feedback;
  final String createdAt;

 const GetReviewData({
    required this.id,
    required this.userID,
    required this.rate,
    required this.feedback,
    required this.createdAt
});


  @override
  List<Object?> get props => [id,userID,rate,feedback,createdAt];

}