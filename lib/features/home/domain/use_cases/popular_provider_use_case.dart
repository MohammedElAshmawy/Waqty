import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/home/domain/entities/popular_provider/popular_response.dart';
import 'package:wqty/features/home/domain/repository/base_home_repository.dart';

class PopularProviderUseCase
    extends BaseUseCase<Failure, PopularResponse, PopularProviderParameter> {
  final BaseHomeRepository baseHomeRepository;

  PopularProviderUseCase(this.baseHomeRepository);

  @override
  Future<Either<Failure, PopularResponse>> call(
      PopularProviderParameter parameter) async {
    return await baseHomeRepository.getPopularProviders(parameter);
  }
}

class PopularProviderParameter extends Equatable {
  final double? latitude;
  final double? longitude;

  const PopularProviderParameter({
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object?> get props => [latitude, longitude];
}
