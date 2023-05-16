
import 'package:equatable/equatable.dart';
import 'package:wqty/home/domain/entities/providers_details/reviews.dart';

class Provider extends Equatable {
  final int id;
  final String name;
  ///
  final String? specialist;
  final int? appointmentsCount;
  final dynamic averageRating;
  final String photo;
  final String latitude;
  final String longitude;
  //
  final dynamic description;
  final String budget;
  ///services
  ///Time and date in providers

  final List<Reviews>? review;

  const Provider({
    required this.id,
    required this.name,
    required this.specialist,
    required this.appointmentsCount,
    required this.averageRating,
    required this.photo,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.budget,
    required this.review,
  });

  @override
  List<dynamic> get props =>
      [
        id,
        name,
        specialist,
        appointmentsCount,
        averageRating,
        photo,
        latitude,
        longitude,
        description,
        review,
      ];
}
