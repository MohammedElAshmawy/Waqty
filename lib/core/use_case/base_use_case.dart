import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

abstract class BaseUseCase<Error,Type,Parameter> {
  Future<Either<Error, Type>> call(Parameter parameter);
}

class NoParameter extends Equatable {
  const NoParameter();

  @override
  List<Object> get props => [];
}
class IdParameter extends Equatable {
  final int id;

  const IdParameter({required this.id});

  @override
  List<Object> get props => [id];
}