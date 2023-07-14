import 'package:equatable/equatable.dart';
import 'package:wqty/features/setting/domain/entities/reviews/reviews_data.dart';

class AllReviewsResponse extends Equatable {
  final bool status;
  final ReviewsData data;

  const AllReviewsResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object?> get props =>[status,data];

}
