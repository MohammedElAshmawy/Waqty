import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/providers_details/review_user_data.dart';

class Review extends Equatable {
  final int id;
  final int providerId;
  final int rate;
  final String description;
  final ReviewUserData user;
  final String createdAt;

  const Review({
    required this.id,
    required this.providerId,
    required this.rate,
    required this.description,
    required this.user,
    required this.createdAt,
  });

  @override
  List<Object> get props => [id, providerId, rate, description, user,createdAt];
}

