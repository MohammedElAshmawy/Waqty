import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/features/schedule/domain/entities/cancel_schedule/canceled_schedule_response.dart';
import 'package:wqty/features/schedule/domain/repository/base_schedule_repository.dart';

class CancelScheduleUseCase
    extends BaseUseCase<Failure, CancelScheduleResponse, CancelScheduleParameter> {
  final BaseScheduleRepository baseScheduleRepository;

  CancelScheduleUseCase(this.baseScheduleRepository);

  @override
  Future<Either<Failure, CancelScheduleResponse>> call(CancelScheduleParameter parameter) async {
    return await baseScheduleRepository.canceledSchedule(parameter);
  }
}
class CancelScheduleParameter extends Equatable {
  final int appointmentId;

  const CancelScheduleParameter({
    required this.appointmentId,
  });

  @override
  List<Object> get props => [appointmentId];
}