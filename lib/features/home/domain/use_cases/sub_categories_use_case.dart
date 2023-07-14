import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/sub_categories/sub_categories_response.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class SubCategoriesUseCase extends BaseUseCase<Failure,
    SubCategoriesResponse,
    IdParameter> {
  final BaseHomeRepository baseHomeRepository;

  SubCategoriesUseCase(this.baseHomeRepository);
  @override
  Future<Either<Failure, SubCategoriesResponse>> call(
      IdParameter parameter) async {
    return await baseHomeRepository.getSubCategories(parameter);
  }
}




