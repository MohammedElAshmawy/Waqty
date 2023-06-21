import 'package:equatable/equatable.dart';

class Provider extends Equatable {
  final int id;
  final String name;
  final String? image;
  final String specialist;
  final double? rate;

  const Provider({
    required this.id,
    required this.name,
    required this.image,
    required this.specialist,
    required this.rate,
  });

  @override
  List<Object?> get props => [id, name, image, specialist, rate];
}