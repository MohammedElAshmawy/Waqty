import 'package:equatable/equatable.dart';

class Provider extends Equatable {
  final String name;
  final String? image;
  final String specialist;
  final double? rate;

  const Provider({
    required this.name,
    required this.image,
    required this.specialist,
    required this.rate,
  });

  @override
  List<Object?> get props => [name, image, specialist, rate];
}