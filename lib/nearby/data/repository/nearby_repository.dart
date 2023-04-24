import 'package:dartz/dartz.dart';
import 'package:wqty/nearby/data/data_source/nearby_data_source.dart';
import 'package:wqty/nearby/domain/repository/base_nearby_repository.dart';

import 'package:wqty/schedule/data/data_source/schedule_data_source.dart';
import 'package:wqty/schedule/domain/repository/base_schedule_repository.dart';

class NearbyRepository extends BaseNearbyRepository {
  BaseNearbyDataSource baseNearbyDataSource;

  NearbyRepository(this.baseNearbyDataSource);



}
