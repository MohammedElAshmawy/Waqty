import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/setting/domain/entities/errors/error_response_get_review_data.dart';
import 'package:wqty/setting/domain/entities/get_review_data.dart';
import 'package:wqty/setting/domain/entities/reviews/all_reviews_response.dart';
import 'package:wqty/setting/domain/repository/base_setting_repository.dart';

class GetReviewDataUseCase extends BaseUseCase<Failure,AllReviewsResponse,NoParameter>{

  final BaseSettingRepository baseSettingRepository;
  GetReviewDataUseCase(this.baseSettingRepository);

  @override
  Future<Either<Failure, AllReviewsResponse>> call(NoParameter parameter) async{
    return await baseSettingRepository.getReviewData();
  }

}