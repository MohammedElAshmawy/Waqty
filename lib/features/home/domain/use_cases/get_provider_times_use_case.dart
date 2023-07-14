import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class ProviderTimesUseCase extends BaseUseCase<Failure,
    ProviderTimesResponse, ProviderTimesParameter> {
  final BaseHomeRepository baseHomeRepository;

  ProviderTimesUseCase(this.baseHomeRepository);
  @override
  Future<Either<Failure, ProviderTimesResponse>> call(
      ProviderTimesParameter parameter) async {
    return await baseHomeRepository.getProviderTimes(parameter);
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
