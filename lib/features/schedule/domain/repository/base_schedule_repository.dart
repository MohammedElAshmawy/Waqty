
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/features/schedule/domain/entities/cancel_schedule/canceled_schedule_response.dart';
import 'package:wqty/features/schedule/domain/entities/schedule_details/schedule_details_response.dart';
import 'package:wqty/features/schedule/domain/entities/schedules/schedules_response.dart';
import 'package:wqty/features/schedule/domain/use_cases/cancel_schedule_use_case.dart';
import 'package:wqty/features/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';

abstract class BaseScheduleRepository{
  Future<Either<Failure,SchedulesResponse>> getAllSchedule();
  Future<Either<Failure,ScheduleDetailsResponse>> getScheduleById(ScheduleDetailsParameter parameter);
  Future<Either<Failure,CancelScheduleResponse>> canceledSchedule(CancelScheduleParameter parameter);


}