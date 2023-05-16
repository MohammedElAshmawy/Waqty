import 'package:equatable/equatable.dart';
import 'package:wqty/home/domain/entities/provider.dart';

class ProviderDetailsResponse extends Equatable {
  final bool status;
  final ProviderDetailsData data;

  const ProviderDetailsResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}

class ProviderDetailsData extends Equatable {
  final Provider provider;

  const ProviderDetailsData({
    required this.provider,
  });

  @override
  List<Object> get props => [provider];
}

//
// class Provider extends Equatable {
//   final int id;
//   final String name;
//   final String specialist;
//   final int appointmentsCount;
//   final dynamic averageRating;
//   final String photo;
//   final String latitude;
//   final String longitude;
//   ///
//   final dynamic description;
//   final List<Reviews>? review;
//
//
//   const Provider({
//     required this.id,
//     required this.name,
//     required this.specialist,
//     required this.appointmentsCount,
//     required this.averageRating,
//     required this.photo,
//     required this.latitude,
//     required this.longitude,
//     required this.description,
//     required this.review,
//   });
//
//   @override
//   List<dynamic> get props =>
//       [
//         id,
//         name,
//         specialist,
//         appointmentsCount,
//         averageRating,
//         photo,
//         latitude,
//         longitude,
//         description,
//         review,
//       ];
// }
//

//
// class Rating extends Equatable {
//   final int id;
//   final int providerId;
//   final int rate;
//   final String review;
//   final int recommended;
//   final UserRating user;
//   final String createdAt;
//
//   const Rating({
//     required this.id,
//     required this.providerId,
//     required this.rate,
//     required this.review,
//     required this.recommended,
//     required this.user,
//     required this.createdAt,
//   });
//
//   @override
//   List<Object> get props => [id, providerId, rate, review,recommended, user,createdAt];
// }
//
// class UserRating extends Equatable {
//   final int id;
//   final String name;
//   final dynamic photo;
//
//   const UserRating({
//     required this.id,
//     required this.name,
//     required this.photo,
//   });
//
//   @override
//   List<dynamic> get props => [id, name, photo];
// }
