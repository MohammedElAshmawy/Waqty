import 'package:equatable/equatable.dart';
import 'package:wqty/home/domain/entities/provider.dart';

class ProviderResponse extends Equatable {
  final bool status;
  final String message;
  final Data data;

  const ProviderResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}

class Data extends Equatable {
  final List<Provider> providers;

  const Data({
    required this.providers,
  });

  @override
  List<Object> get props => [providers];
}
//
// class Provider extends Equatable {
//   /// النوع بيتاعه اسنان مثلا
//   ///
//   final int id;
//   final String name;
//   final String photo;
//   final String createdAt;
//   ///
//   final dynamic rate;
//
//   const Provider({
//     required this.id,
//     required this.name,
//     required this.photo,
//     required this.createdAt,
//     required this.rate,
//   });
//
//   @override
//   List<Object> get props => [
//         id,
//         name,
//         photo,
//         createdAt,
//         rate,
//       ];
// }
