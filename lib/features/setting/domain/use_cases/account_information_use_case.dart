import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/features/setting/domain/entities/account_information/account_information_response.dart';
import 'package:wqty/features/setting/domain/repository/base_setting_repository.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

class GetUserDtaUseCase extends BaseUseCase<Failure,AccountInformationResponse,NoParameter>{
 final BaseSettingRepository baseSettingRepository;
  GetUserDtaUseCase(this.baseSettingRepository);

 @override
  Future<Either<Failure,AccountInformationResponse>> call(NoParameter parameter) async {
    return await baseSettingRepository.getUserData();
  }
}