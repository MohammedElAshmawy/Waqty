import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';

class PopularResponse extends Equatable {
  final bool status;

  final PopularData data;

  const PopularResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

class PopularData extends Equatable {
  final List<PopularProvider> categories;

  const PopularData({required this.categories});

  @override
  List<Object> get props => [categories];

}

class PopularProvider extends Equatable {

  final int id;
  final String title;
  final List<Provider> popular;

  const PopularProvider({
    required this.id,
    required this.title,
    required this.popular,
  });

  @override
  List<Object> get props => [id, title, popular];
}

