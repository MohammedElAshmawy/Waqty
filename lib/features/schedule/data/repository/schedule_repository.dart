import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/network_info.dart';
import 'package:wqty/core/utils/app_strings.dart';

import 'package:wqty/features/schedule/data/data_source/schedule_data_source.dart';
import 'package:wqty/features/schedule/data/data_source/schedule_local_data_source.dart';
import 'package:wqty/features/schedule/data/models/cancel_schedule_model/canceled_schedule_response.dart';
import 'package:wqty/features/schedule/data/models/schedule_details/schedule_details_response_model.dart';
import 'package:wqty/features/schedule/data/models/schedules/schedules_response_model.dart';
import 'package:wqty/features/schedule/domain/repository/base_schedule_repository.dart';
import 'package:wqty/features/schedule/domain/use_cases/cancel_schedule_use_case.dart';
import 'package:wqty/features/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';

class ScheduleRepository extends BaseScheduleRepository {
  final NetworkInfo networkInfo;
  final BaseScheduleDataSource baseScheduleDataSource;
  final BaseScheduleLocalDataSource baseScheduleLocalDataSource;

  ScheduleRepository({
    required this.networkInfo,
    required this.baseScheduleDataSource,
    required this.baseScheduleLocalDataSource,
  });

  @override
  Future<Either<Failure, SchedulesResponseModel>> getAllSchedule() async {
    if(await networkInfo.isOnline){
      try {
        final remoteAllSchedules = await baseScheduleDataSource.getAllSchedule();
        await baseScheduleLocalDataSource.cashData(remoteAllSchedules.fold((l) {throw ServerException;}, (r) =>r),AppStrings.saveGetAllScheduleToShared);
        return remoteAllSchedules;
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    }else{
      try {
        return right(await baseScheduleLocalDataSource.getAllSchedule());
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, ScheduleDetailsResponseModel>> getScheduleById(
      ScheduleDetailsParameter parameter) async {
    if(await networkInfo.isOnline){
      try {
        final remoteScheduleDetails = await baseScheduleDataSource.getScheduleById(parameter);
        await baseScheduleLocalDataSource.cashData(remoteScheduleDetails.fold((l) {throw ServerException;}, (r) =>r),AppStrings.saveGetScheduleDetailsToShared(parameter.id));
        return remoteScheduleDetails;
      } on ServerException catch (failure) {
        return Left(ServerFailure(message: failure.serverFailure.message));
      }
    }else{
      try {
        return right(await baseScheduleLocalDataSource.getScheduleById(parameter));
      } on CashedException catch (failure) {
        return left(CashedFailure(message: failure.cashedFailure.message));
      }
    }
  }

  @override
  Future<Either<Failure, CancelScheduleResponseModel>> canceledSchedule(
      CancelScheduleParameter parameter) async {
    try {
      return await baseScheduleDataSource.cancelSchedule(parameter);
    } on ServerException catch (failure) {
      return Left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
