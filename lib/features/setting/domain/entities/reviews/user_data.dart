
import 'package:equatable/equatable.dart';

class UserData extends Equatable {
 final int id;
 final String name;
  final String photo;

  const UserData({
    required this.id,
    required this.name,
    required this.photo,
  });

  @override
  List<Object?> get props => [id,name,photo];


}