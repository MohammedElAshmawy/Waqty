import 'package:equatable/equatable.dart';

class GenderRequest extends Equatable {
  final String gender;

  const GenderRequest({
    required this.gender,
  });

  @override
  List<Object> get props => [
        gender,
      ];
}
