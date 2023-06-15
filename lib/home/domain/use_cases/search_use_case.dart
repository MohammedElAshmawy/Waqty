import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/search/search_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class SearchUseCase
    extends BaseUseCase<Failure, SearchResponse, SearchParameter> {
  final BaseHomeRepository baseHomeRepository;

  SearchUseCase(this.baseHomeRepository);

  @override
  Future<Either<Failure, SearchResponse>> call(
      SearchParameter parameter) async {
    return await baseHomeRepository.searchNameOrCategory(parameter);
  }
}

class SearchParameter extends Equatable {
  final String name;

  const SearchParameter({
    required this.name,
  });

  @override
  List<Object> get props => [name];
}
