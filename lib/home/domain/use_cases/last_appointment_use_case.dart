import 'package:dartz/dartz.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/Last_appointment/Last_appointment.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class LastAppointmentUseCase
    extends BaseUseCase<Failure, LastAppointment, NoParameter> {
  final BaseHomeRepository baseHomeRepository;

  LastAppointmentUseCase(this.baseHomeRepository);

  @override
  Future<Either<Failure, LastAppointment>> call(
      NoParameter parameter) async {
    return await baseHomeRepository.lastAppointment();
  }
}
