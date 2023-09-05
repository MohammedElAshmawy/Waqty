import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/exceptions.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/features/setting/data/models/account_information_model/account_information_response_model.dart';
import 'package:wqty/features/setting/data/models/feedback_model/feedback_response_model.dart';
import 'package:wqty/features/setting/data/models/reviews_model/all_reviews_response_model.dart';
import 'package:wqty/features/setting/data/models/update_profile_model/update_profile_response_model.dart';
import 'package:wqty/features/setting/data/data_source/setting_remote_data_sourece.dart';
import 'package:wqty/features/setting/data/models/update_password_model/update_password_response_model.dart';
import 'package:wqty/features/setting/domain/repository/base_setting_repository.dart';
import 'package:wqty/features/setting/domain/use_cases/send_feedback_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/update_password_usecase.dart';
import 'package:wqty/features/setting/domain/use_cases/update_profile_use_case.dart';

class SettingRepository extends BaseSettingRepository {
  final BaseSettingRemoteDataSource baseSettingRemoteDataSource;

  SettingRepository(this.baseSettingRemoteDataSource);

  @override
  Future<Either<Failure, AccountInformationResponseModel>> getUserData() async {
    try {
      print(baseSettingRemoteDataSource.getUserData());
      return await baseSettingRemoteDataSource.getUserData();
    } on ServerException catch (failure) {
      return left(
        ServerFailure(message: failure.serverFailure.message),
      );
    }
  }

  @override
  Future<Either<Failure, UpdatePasswordResponseModel>> updatePassword(
      UpdatePasswordParameter parameter) async {
    try {
      return await baseSettingRemoteDataSource.updatePassword(parameter);
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, UpdateProfileResponseModel>> updateProfile(
      UpdateProfileParameter parameter) async {
    try {
      return await baseSettingRemoteDataSource.updateProfile(parameter);
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, FeedbackResponseModel>> sendFeedback(
      SendFeedbackParameter parameter) async {
    try {
      return await baseSettingRemoteDataSource.sendFeedback(parameter);
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }

  @override
  Future<Either<Failure, AllReviewsResponseModel>> getReviewData() async {
    try {
      return await baseSettingRemoteDataSource.getReviewData();
    } on ServerException catch (failure) {
      return left(ServerFailure(message: failure.serverFailure.message));
    }
  }
}
