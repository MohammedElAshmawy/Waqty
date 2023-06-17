import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';

import 'package:wqty/schedule/data/data_source/schedule_data_source.dart';
import 'package:wqty/schedule/data/models/all_schedules_models/schedule_response_model.dart';
import 'package:wqty/schedule/domain/repository/base_schedule_repository.dart';

class ScheduleRepository extends BaseScheduleRepository {
  BaseScheduleDataSource baseScheduleDataSource;

  ScheduleRepository(this.baseScheduleDataSource);

  @override
  Future<Either<Failure, ScheduleResponseModel>> getAllSchedule() async {
    try {
      return await baseScheduleDataSource.getAllSchedule();
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
