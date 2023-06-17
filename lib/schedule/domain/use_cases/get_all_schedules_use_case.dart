import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule_response.dart';
import 'package:wqty/schedule/domain/repository/base_schedule_repository.dart';

class GetAllScheduleUseCase
    extends BaseUseCase<Failure, ScheduleResponse, NoParameter> {
  final BaseScheduleRepository baseScheduleRepository;

  GetAllScheduleUseCase(this.baseScheduleRepository);

  @override
  Future<Either<Failure, ScheduleResponse>> call(NoParameter parameter) async {
    return await baseScheduleRepository.getAllSchedule();
  }
}
