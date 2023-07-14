import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/categories/categories_response.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class CategoriesUseCase
    extends BaseUseCase<Failure, CategoriesResponse, NoParameter> {
  final BaseHomeRepository baseHomeRepository;

  CategoriesUseCase(this.baseHomeRepository);

  @override
  Future<Either<Failure, CategoriesResponse>> call(
      NoParameter parameter) async {
    return await baseHomeRepository.getCategories();
  }
}
