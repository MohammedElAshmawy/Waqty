import 'package:equatable/equatable.dart';

class ProviderTimesRequest extends Equatable {
  final int providerId;
  final String date;

  const ProviderTimesRequest({
    required this.providerId,
    required this.date,
  });

  @override
  List<Object> get props => [providerId, date];
}