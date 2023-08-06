import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/data/models/Last_appointment_model/Last_appointment_model.dart';
import 'package:wqty/features/home/data/models/categories_models/categories_response_model.dart';
import 'package:wqty/features/home/data/models/popular_provider_model/popular_response_model.dart';
import 'package:wqty/features/home/data/models/providers_details_models/provider_details_response_model.dart';
import 'package:wqty/features/home/data/models/providers_models/provider_response.dart';
import 'package:wqty/features/home/data/models/sub_categories_models/sub_categories_response_model.dart';
import 'package:wqty/features/schedule/data/models/schedule_details/schedule_details_response_model.dart';
import 'package:wqty/features/schedule/data/models/schedules/schedules_response_model.dart';
import 'package:wqty/features/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';

abstract class BaseScheduleLocalDataSource {
  Future<void> cashData(dynamic cashModel,String cashName);
  Future<SchedulesResponseModel> getAllSchedule();
  Future<ScheduleDetailsResponseModel> getScheduleById(ScheduleDetailsParameter parameter);


}

class ScheduleLocalDataSource implements BaseScheduleLocalDataSource {
  @override
  Future<void> cashData(dynamic cashModel,String cashName) {
    return CacheHelper.setDataInShared(
        key: cashName,
        value: json.encode(cashModel.toJson()));
  }


  @override
  Future<SchedulesResponseModel> getAllSchedule() async{
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveGetAllScheduleToShared);
    if (jsonString != null) {
      return  SchedulesResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

  @override
  Future<ScheduleDetailsResponseModel> getScheduleById(
      ScheduleDetailsParameter parameter) async {
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveGetScheduleDetailsToShared(parameter.id));
    if (jsonString != null) {
      return  ScheduleDetailsResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

}
