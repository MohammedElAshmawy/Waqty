import 'dart:convert';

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

abstract class BaseHomeLocalDataSource {
  Future<void> cashData(dynamic cashModel,String cashName);
  Future<CategoriesResponseModel> getCategories();
  Future<LastAppointmentModel> lastAppointment();
  Future<PopularResponseModel> getPopularProvider();
  Future<SubCategoriesResponseModel> getSubCategories(IdParameter idParameter);
  Future<ProviderResponseModel> getProviders(IdParameter idParameter);
  Future<ProviderDetailsResponseModel> getProviderDetails(IdParameter idParameter);


}

class HomeLocalDataSource implements BaseHomeLocalDataSource {

  @override
  Future<void> cashData(dynamic cashModel,String cashName) {

    return CacheHelper.setDataInShared(
        key: cashName,
        value: json.encode(cashModel.toJson()));
  }

  @override
  Future<CategoriesResponseModel> getCategories() async{
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveGetCategoriesToShared);
    if (jsonString != null) {
      return  CategoriesResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

  @override
  Future<LastAppointmentModel> lastAppointment() async {
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveLastAppointmentToShared);
    if (jsonString != null) {
      return  LastAppointmentModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

  @override
  Future<PopularResponseModel> getPopularProvider() async {
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.savePopularProviderToShared);
    if (jsonString != null) {
      return  PopularResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

  @override
  Future<SubCategoriesResponseModel> getSubCategories(IdParameter idParameter) async {
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveSubCategoriesToShared(idParameter.id));
    if (jsonString != null) {
      return  SubCategoriesResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

  @override
  Future<ProviderResponseModel> getProviders(IdParameter idParameter) async {
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveGetProvidersToShared(idParameter.id));
    if (jsonString != null) {
      return  ProviderResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

  @override
  Future<ProviderDetailsResponseModel> getProviderDetails(
      IdParameter idParameter) async {
    final jsonString = CacheHelper.getStringDataFromShared(
        AppStrings.saveGetProviderDetailsToShared(idParameter.id));
    if (jsonString != null) {
      return  ProviderDetailsResponseModel.fromJson(json.decode(jsonString));
    } else {
      throw CashedException(cashedFailure: CashedFailure.fromJson(null));
    }
  }

}
