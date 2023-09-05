import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/schedule/domain/entities/schedules/schedules_response.dart';
import 'package:wqty/features/schedule/domain/repository/base_schedule_repository.dart';

class GetAllScheduleUseCase
    extends BaseUseCase< SchedulesResponse, NoParameter> {
  final BaseScheduleRepository baseScheduleRepository;

  GetAllScheduleUseCase(this.baseScheduleRepository);

  @override
  Future<Either<Failure, SchedulesResponse>> call(NoParameter parameter) async {
    return await baseScheduleRepository.getAllSchedule();
  }
}
