import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/providers/provider_response.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class ProvidersUseCase extends BaseUseCase<Failure,
    ProviderResponse, IdParameter> {
  final BaseHomeRepository baseHomeRepository;

  ProvidersUseCase(this.baseHomeRepository);
  @override
  Future<Either<Failure, ProviderResponse>> call(
      IdParameter parameter) async {
    return await baseHomeRepository.getProviders(parameter);
  }
}


