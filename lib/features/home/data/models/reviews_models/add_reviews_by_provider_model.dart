
import 'package:wqty/features/home/domain/entities/reviews_by_provider/add_reviews_by_provider.dart';

class AddReviewRequestModel extends AddReviewRequest {

  const AddReviewRequestModel({
    required super.providerId,
    required super.rate,
    required super.review,
    required super.recommended,
  });

  Map<String, dynamic> toJson() => {
    "provider_id": providerId,
    "rate": rate,
    "review": review,
    "recommended": recommended,
  };
}
