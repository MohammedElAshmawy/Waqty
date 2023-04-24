import 'package:dartz/dartz.dart';

import 'package:wqty/schedule/data/data_source/schedule_data_source.dart';
import 'package:wqty/schedule/domain/repository/base_schedule_repository.dart';

class ScheduleRepository extends BaseScheduleRepository {
  BaseScheduleDataSource baseScheduleDataSource;

  ScheduleRepository(this.baseScheduleDataSource);



}
