import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/sub_categories/sub_categories_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class SubCategoriesUseCase extends BaseUseCase<ErrorResponse,
    SubCategoriesResponse,
    IdParameter> {
  final BaseHomeRepository baseHomeRepository;

  SubCategoriesUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, SubCategoriesResponse>> call(
      IdParameter parameter) async {
    return await baseHomeRepository.getSubCategories(parameter.id);
  }
}




