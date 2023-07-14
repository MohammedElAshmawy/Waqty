import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/search_location.dart';
import 'package:wqty/features/nearby/domain/repository/base_nearby_repository.dart';

class SearchLocationUseCase extends BaseUseCase<Failure,
    SearchLocation,
    SearchLocationParameter> {
  final BaseNearbyRepository baseNearbyRepository;

  SearchLocationUseCase(this.baseNearbyRepository);
  @override
  Future<Either<Failure, SearchLocation>> call(
      SearchLocationParameter parameter) async {
    return await baseNearbyRepository.searchLocation(parameter);
  }
}


class SearchLocationParameter extends Equatable {
  final String place;

  const SearchLocationParameter({
    required this.place,
  });

  @override
  List<Object> get props => [place];
}
