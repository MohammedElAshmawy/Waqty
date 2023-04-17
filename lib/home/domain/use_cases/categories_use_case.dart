import 'package:dartz/dartz.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/categories/categories_response.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class CategoriesUseCase extends BaseUseCase<ErrorResponse,
    CategoriesResponse, NoParameter> {
  final BaseHomeRepository baseHomeRepository;

   CategoriesUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, CategoriesResponse>> call(
      NoParameter parameter) async {
    return await baseHomeRepository.getCategories();
  }
}


