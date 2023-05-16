import 'package:equatable/equatable.dart';

class ReviewUserData extends Equatable {
  final int id;
  final String name;
  final dynamic photo;

  const ReviewUserData({
    required this.id,
    required this.name,
    required this.photo,
  });

  @override
  List<dynamic> get props => [id, name, photo];
}