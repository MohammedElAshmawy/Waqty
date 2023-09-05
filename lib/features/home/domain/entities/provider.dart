

import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/providers_details/review.dart';
import 'package:wqty/features/home/domain/entities/providers_details/service.dart';

class Provider extends Equatable {
  final int id;
  final String name;
  final String? specialist;
  final int? appointmentsCount;
  final dynamic averageRating;
  final String? photo;
  final int? clientTime ;
  final String? latitude;
  final String? longitude;
  final List<ProviderService>? services;

  final String? description;
  final String? budget;

  ///Time and date in providers

  final List<Review>? reviews;

  const Provider({
    required this.id,
    required this.name,
    required this.specialist,
    required this.appointmentsCount,
    required this.averageRating,
    required this.photo,
    required this.clientTime,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.budget,
    required this.services,
    required this.reviews,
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
        services,
        description,
        reviews,
      ];
}
