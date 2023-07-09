import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';

import 'package:wqty/schedule/data/data_source/schedule_data_source.dart';
import 'package:wqty/schedule/data/models/cancel_schedule_model/canceled_schedule_response.dart';
import 'package:wqty/schedule/data/models/schedule_details_response_model.dart';
import 'package:wqty/schedule/data/models/schedules_response_model.dart';
import 'package:wqty/schedule/domain/repository/base_schedule_repository.dart';
import 'package:wqty/schedule/domain/use_cases/cancel_schedule_use_case.dart';
import 'package:wqty/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';

class ScheduleRepository extends BaseScheduleRepository {
  BaseScheduleDataSource baseScheduleDataSource;

  ScheduleRepository(this.baseScheduleDataSource);

  @override
  Future<Either<Failure, SchedulesResponseModel>> getAllSchedule() async {
    try {
      print(baseScheduleDataSource.getAllSchedule());
      return await baseScheduleDataSource.getAllSchedule();
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, ScheduleDetailsResponseModel>> getScheduleById(ScheduleDetailsParameter parameter)async {
    try {
      print( baseScheduleDataSource.getScheduleById(parameter));
      return await baseScheduleDataSource.getScheduleById(parameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, CancelScheduleResponseModel>> canceledSchedule(CancelScheduleParameter parameter)async {
    try {
      return await baseScheduleDataSource.cancelSchedule(parameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
