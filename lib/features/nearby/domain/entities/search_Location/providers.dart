
import 'package:equatable/equatable.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/provider.dart';

class Providers extends Equatable {
  final List<Provider> providersSearch;

  const Providers({
    required this.providersSearch,
  });

  @override
  List<Object> get props => [providersSearch];
}