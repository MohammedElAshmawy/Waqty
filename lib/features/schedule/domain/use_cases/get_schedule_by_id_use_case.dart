import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/schedule/domain/entities/schedule_details/schedule_details_response.dart';
import 'package:wqty/features/schedule/domain/repository/base_schedule_repository.dart';

class GetScheduleDetailsByIdUseCase extends BaseUseCase<
    ScheduleDetailsResponse, ScheduleDetailsParameter> {
  final BaseScheduleRepository baseScheduleRepository;

  GetScheduleDetailsByIdUseCase(this.baseScheduleRepository);

  @override
  Future<Either<Failure, ScheduleDetailsResponse>> call(
      ScheduleDetailsParameter parameter) async {
    return await baseScheduleRepository.getScheduleById(parameter);
  }
}

class ScheduleDetailsParameter extends Equatable {
  final int id;

  const ScheduleDetailsParameter({
    required this.id,
  });

  @override
  List<Object> get props => [id];
}
