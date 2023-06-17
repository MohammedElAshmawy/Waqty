
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule_response.dart';

abstract class BaseScheduleRepository{
  Future<Either<Failure,ScheduleResponse>> getAllSchedule();


}