import 'package:equatable/equatable.dart';

class SearchLocationResponse extends Equatable {
  final bool status;
  final SearchLocationData data;

  const SearchLocationResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

class SearchLocationData extends Equatable {
  final List<SearchLocationProvider> providersSearch;

  const SearchLocationData({
    required this.providersSearch,
  });

  @override
  List<Object> get props => [providersSearch];
}

class SearchLocationProvider extends Equatable {
  final int id;
  final String name;
  final String? photo;
  final String specialist;
  final String? description;
  final dynamic rate;

  const SearchLocationProvider({
    required this.id,
    required this.name,
    required this.photo,
    required this.specialist,
     required this.description,
     required this.rate,
  });

  @override
  List<Object?> get props =>
      [id, name,photo,specialist,description,rate];

}
