import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/errors/error_message_model.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/nearby/domain/entities/search_Location/search_Location.dart';
import 'package:wqty/nearby/domain/repository/base_nearby_repository.dart';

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
