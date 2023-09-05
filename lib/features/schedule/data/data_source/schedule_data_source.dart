import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:wqty/core/api/api_consumer.dart';
import 'package:wqty/core/api/end_points.dart';
import 'package:wqty/core/errors_and_success_response/errors_model/message_error.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/schedule/data/models/cancel_schedule_model/cancel_schedule_request_model.dart';
import 'package:wqty/features/schedule/data/models/cancel_schedule_model/canceled_schedule_response.dart';
import 'package:wqty/features/schedule/data/models/schedule_details/schedule_details_response_model.dart';
import 'package:wqty/features/schedule/data/models/schedules/schedules_response_model.dart';
import 'package:wqty/features/schedule/domain/use_cases/cancel_schedule_use_case.dart';
import 'package:wqty/features/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';

abstract class BaseScheduleDataSource {
  Future<Either<Failure, SchedulesResponseModel>> getAllSchedule();

  Future<Either<Failure, ScheduleDetailsResponseModel>> getScheduleById(
      ScheduleDetailsParameter parameter);

  Future<Either<Failure, CancelScheduleResponseModel>> cancelSchedule(
      CancelScheduleParameter parameter);
}

class ScheduleDataSource implements BaseScheduleDataSource {
  ApiConsumer apiConsumer;

  ScheduleDataSource({required this.apiConsumer});

  @override
  Future<Either<Failure, SchedulesResponseModel>> getAllSchedule() async {
    final response = await apiConsumer.get(EndPoints.schedulesUrl, {
      AppStrings.appAuthorization:
          "${AppStrings.appBearer} ${KApiConstant.userToken}",
    });
    if (response.statusCode == 200) {
      return Right(SchedulesResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, ScheduleDetailsResponseModel>> getScheduleById(
      ScheduleDetailsParameter parameter) async {
    final response =
        await apiConsumer.get(EndPoints.scheduleDetailsUrl(parameter.id), {
      AppStrings.appAuthorization:
          "${AppStrings.appBearer} ${KApiConstant.userToken}",
    });

    if (response.statusCode == 200) {
      return Right(
          ScheduleDetailsResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

  @override
  Future<Either<Failure, CancelScheduleResponseModel>> cancelSchedule(
      CancelScheduleParameter parameter) async {
    final response = await apiConsumer.post(
        EndPoints.scheduleCancelUrl,
        CancelScheduleRequestModel(
          appointmentId: parameter.appointmentId,
        ).toJson(),
        {
          AppStrings.appAuthorization:
              "${AppStrings.appBearer} ${KApiConstant.userToken}",
        });

    if (response.statusCode == 200) {
      return Right(
          CancelScheduleResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }
}
