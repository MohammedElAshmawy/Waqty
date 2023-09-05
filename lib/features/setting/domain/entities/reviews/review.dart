import 'package:equatable/equatable.dart';
import 'package:wqty/features/setting/domain/entities/reviews/user_data.dart';

class Review extends Equatable{
  final int id;
  final int rate;
  final String feedback;
  final String createdAt;
  final UserData user;

  const Review({
    required this.id,
    required this.rate,
    required this.feedback,
    required this.createdAt,
    required this.user,
  });

  @override
  List<Object?> get props =>[id,rate,feedback,createdAt,user];

}
