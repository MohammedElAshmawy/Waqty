import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';

class ProviderResponse extends Equatable {
  final bool status;
  final Data data;

  const ProviderResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

class Data extends Equatable {
  final List<Provider> providers;

  const Data({
    required this.providers,
  });

  @override
  List<Object> get props => [providers];
}
