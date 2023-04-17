import 'package:dartz/dartz.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/providers_details/provide_details_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class ProviderDetailsUseCase extends BaseUseCase<ErrorResponse,
    ProviderDetailsResponse, IdParameter> {
  final BaseHomeRepository baseHomeRepository;

  ProviderDetailsUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, ProviderDetailsResponse>> call(
      IdParameter parameter) async {
    return await baseHomeRepository.getProviderDetails(parameter.id);
  }
}