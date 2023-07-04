import 'package:equatable/equatable.dart';

class PopularRequest extends Equatable {
  final double? latitude;
  final double? longitude;

  const PopularRequest({required this.latitude, required this.longitude});

  @override
  List<Object?> get props => [latitude, longitude];
}
