import 'package:equatable/equatable.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/providers.dart';

class SearchLocation extends Equatable {
  final bool status;
  final Providers data;

  const SearchLocation({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}



