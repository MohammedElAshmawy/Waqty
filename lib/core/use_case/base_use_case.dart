import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';

abstract class BaseUseCase<Type,Parameter> {
  Future<Either<Failure,Type>> call(Parameter parameter);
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