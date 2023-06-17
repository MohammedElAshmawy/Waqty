import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/network/errors/message_error.dart';
import 'package:wqty/core/utils/api_constant.dart';
import 'package:wqty/schedule/data/models/all_schedules_models/schedule_response_model.dart';


abstract class BaseScheduleDataSource {
  Future<Either<Failure,ScheduleResponseModel>> getAllSchedule();

}

class ScheduleDataSource implements BaseScheduleDataSource {
  @override
  Future<Either<Failure, ScheduleResponseModel>> getAllSchedule()async{
    final url = KApiConstant.schedulesUrl();
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${KApiConstant.userToken}",
      },
    );
    if (response.statusCode == 200) {
      return Right(
          ScheduleResponseModel.fromJson(json.decode(response.body)));
    } else if (response.statusCode == 401) {
      return Left(MessageError.fromJson(json.decode(response.body)));
    } else {
      throw ServerException(
          serverFailure: ServerFailure.fromJson(json.decode(response.body)));
    }
  }

}
