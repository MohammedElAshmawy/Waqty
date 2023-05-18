import 'package:equatable/equatable.dart';

class ProviderService extends Equatable {
  final int id;
  final int providerId;
  final String title;
  final String price;

  const ProviderService({
    required this.id,
    required this.providerId,
    required this.title,
    required this.price,
  });

  @override
  List<Object> get props => [id, providerId, title, price];
}
