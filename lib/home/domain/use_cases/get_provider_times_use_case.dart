import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_request.dart';
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class ProviderTimesUseCase extends BaseUseCase<ErrorResponse,
    ProviderTimesResponse, ProviderTimesParameter> {
  final BaseHomeRepository baseHomeRepository;

  ProviderTimesUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, ProviderTimesResponse>> call(
      ProviderTimesParameter parameter) async {
    return await baseHomeRepository.getProviderTimes(ProviderTimesRequest(
      providerId: parameter.providerId,
      date: parameter.date,
    ));
  }
}

class ProviderTimesParameter extends Equatable {
  final int providerId;
  final String date;

  const ProviderTimesParameter({
    required this.providerId,
    required this.date,
  });

  @override
  List<Object> get props => [providerId, date];
}
