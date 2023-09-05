
import 'package:equatable/equatable.dart';
import 'package:wqty/features/setting/domain/entities/reviews/review.dart';

class ReviewsData extends Equatable {
  final List<Review> reviews;

  const ReviewsData({
    required this.reviews,
  });

  @override
  List<Object?> get props => [reviews];

}
