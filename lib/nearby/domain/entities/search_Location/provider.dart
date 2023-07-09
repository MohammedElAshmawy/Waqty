import 'package:equatable/equatable.dart';

class Provider extends Equatable {
  final int id;
  final String name;
  final String? photo;
  final String specialist;
  final String? description;
  final dynamic rate;

  const Provider({
    required this.id,
    required this.name,
    required this.photo,
    required this.specialist,
    required this.description,
    required this.rate,
  });

  @override
  List<Object?> get props =>
      [id, name,photo,specialist,description,rate];

}