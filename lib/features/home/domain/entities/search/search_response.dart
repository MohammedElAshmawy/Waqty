import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/search/search_data.dart';

class SearchResponse extends Equatable {
  final bool status;
  final SearchData data;

  const SearchResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}




