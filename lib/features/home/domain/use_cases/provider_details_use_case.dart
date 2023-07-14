import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/providers_details/provide_details_response.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class ProviderDetailsUseCase extends BaseUseCase<Failure,
    ProviderDetailsResponse, IdParameter> {
  final BaseHomeRepository baseHomeRepository;

  ProviderDetailsUseCase(this.baseHomeRepository);
  @override
  Future<Either<Failure, ProviderDetailsResponse>> call(
      IdParameter parameter) async {
    return await baseHomeRepository.getProviderDetails(parameter);
  }
}