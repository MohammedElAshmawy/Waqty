import 'package:dartz/dartz.dart';
import 'package:wqty/Settings/domain/entities/user_data_entities.dart';
import 'package:wqty/Settings/domain/repository/base_setting_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/data/models/errors_response_models/error_response_unauthenticated_model.dart';

class GetUserDtaUseCase extends BaseUseCase<ErrorResponseModel,GetUserDataEntities,NoParameter>{
 final BaseSettingRepository baseSettingRepository;
  GetUserDtaUseCase(this.baseSettingRepository);

  Future<Either<ErrorResponseModel,GetUserDataEntities>> call(NoParameter parameter) async {
    return await baseSettingRepository.getUserData();
  }
}