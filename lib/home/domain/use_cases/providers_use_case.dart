import 'package:dartz/dartz.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/providers/provider_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class ProvidersUseCase extends BaseUseCase<ErrorResponse,
    ProviderResponse, IdParameter> {
  final BaseHomeRepository baseHomeRepository;

  ProvidersUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, ProviderResponse>> call(
      IdParameter parameter) async {
    return await baseHomeRepository.getProviders(parameter.id);
  }
}


